# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Mascot < Base
      schema("Mascot")

      sig { returns(NilClass) }
      def delete
        e621.mascots.delete(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.mascots.update(id, **options)
      end
    end
  end
end
