# frozen_string_literal: true
# typed: strict

class E621
  class RatelimitOptions < T::Struct
    # whether to retry 429 responses, after Retry-After (or retry_delay, doubled per attempt, if it's missing)
    const(:retry, T::Boolean, default: true)
    const(:max_retries, Integer, default: 3)
    # in seconds
    const(:retry_delay, Numeric, default: 1)
    # in seconds, caps both Retry-After and the fallback
    const(:max_retry_delay, Numeric, default: 60)
    # called every time a request gets ratelimited, before waiting (or raising)
    const(:on_ratelimit, T.nilable(T.proc.params(info: RatelimitInfo).void))
  end
end
