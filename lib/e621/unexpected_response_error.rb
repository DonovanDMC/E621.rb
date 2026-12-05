# frozen_string_literal: true
# typed: strict

class E621
  class UnexpectedResponseError < E621OpenAPI::Error
    extend(T::Sig)

    private

    sig { params(body: T.untyped).returns(T.nilable(String)) }
    def message_from(body)
      if body.is_a?(Hash)
        # OAuth errors
        return "#{body[:error]}: #{body[:error_description]}" if body[:error].is_a?(String) && body[:error_description]
        if body[:errors].is_a?(Hash)
          return body[:errors].map { |key, value| "#{key}: #{value.is_a?(Array) ? value.join(', ') : value}" }.join("\n")
        end
      end
      super
    end
  end
end
