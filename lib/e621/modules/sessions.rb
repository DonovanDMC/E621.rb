# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Sessions < Base
      sig { params(authenticity_token: String, options: T.untyped).returns(T.untyped) }
      def create(authenticity_token:, **options)
        client.sessions_create(authenticity_token: authenticity_token, session: options)
      end

      sig { params(authenticity_token: String).returns(String) }
      def destroy(authenticity_token)
        client.sessions_destroy(authenticity_token: authenticity_token)
      end

      sig { params(authenticity_token: String, options: T.untyped).returns(T.untyped) }
      def verify_totp(authenticity_token:, **options)
        client.sessions_verify_totp(authenticity_token: authenticity_token, totp: options)
      end
    end
  end
end
