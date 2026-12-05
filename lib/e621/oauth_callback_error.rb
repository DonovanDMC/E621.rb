# frozen_string_literal: true
# typed: strict

class E621
  # Raised by OAuthClient#handle_callback when e621 redirected back with an error, or the callback is invalid.
  class OAuthCallbackError < StandardError
    extend(T::Sig)

    # e.g. access_denied, or invalid_state if the state doesn't match
    sig { returns(String) }
    attr_reader(:error)

    sig { returns(T.nilable(String)) }
    attr_reader(:error_description, :state)

    sig { params(error: String, error_description: T.nilable(String), state: T.nilable(String)).void }
    def initialize(error, error_description, state)
      @error = error
      @error_description = error_description
      @state = state
      super(error_description ? "#{error}: #{error_description}" : error)
    end
  end
end
