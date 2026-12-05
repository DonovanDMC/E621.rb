# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Appeal < Base
      schema("Appeal")

      sig { returns(Models::Appeal) }
      def claim
        e621.appeals.claim(id)
      end

      sig { returns(Models::Appeal) }
      def unclaim
        e621.appeals.unclaim(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.appeals.update(id, **options)
      end
    end
  end
end
