# frozen_string_literal: true
# typed: strict

require("time")

class E621
  # Raised for a 429 that wasn't retried, or ran out of retries.
  class RatelimitError < UnexpectedResponseError
    extend(T::Sig)

    # seconds, nil if Retry-After was missing or unparsable
    sig { returns(T.nilable(Numeric)) }
    attr_reader(:retry_after)

    sig { params(request: Net::HTTPRequest, response: Net::HTTPResponse, body: T.untyped).void }
    def initialize(request, response, body)
      @retry_after = T.let(self.class.parse_retry_after(response), T.nilable(Numeric))
      super
    end

    # Retry-After is either seconds or an HTTP date
    sig { params(response: Net::HTTPResponse).returns(T.nilable(Numeric)) }
    def self.parse_retry_after(response)
      header = response["Retry-After"]
      return nil if header.nil? || header.empty?
      return [Float(header), 0].max if header.match?(/\A\s*\d+(\.\d+)?\s*\z/)
      [(Time.httpdate(header) - Time.now).round, 0].max
    rescue ArgumentError
      nil
    end
  end
end
