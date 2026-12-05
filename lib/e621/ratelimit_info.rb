# frozen_string_literal: true
# typed: strict

class E621
  class RatelimitInfo < T::Struct
    # 1-indexed
    const(:attempt, Integer)
    const(:max_retries, Integer)
    const(:request, Net::HTTPRequest)
    const(:response, Net::HTTPResponse)
    # nil if Retry-After is missing or unparsable
    const(:retry_after, T.nilable(Numeric))
    const(:will_retry, T::Boolean)
  end
end
