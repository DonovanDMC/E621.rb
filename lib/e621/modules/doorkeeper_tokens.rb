# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class DoorkeeperTokens < Base
      sig { params(options: T.untyped).returns(T.untyped) }
      def create(**options)
        T.unsafe(client).doorkeeper_tokens_create(**options)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def introspect(**options)
        T.unsafe(client).doorkeeper_tokens_introspect(**options)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def revoke(**options)
        T.unsafe(client).doorkeeper_tokens_revoke(**options)
      end
    end
  end
end
