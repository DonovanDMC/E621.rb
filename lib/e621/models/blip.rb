# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Blip < Base
      schema("Blip")

      sig { returns(String) }
      def delete
        e621.blips.delete(id)
      end

      sig { returns(NilClass) }
      def destroy
        e621.blips.destroy(id)
      end

      sig { params(type: T.untyped).returns(T.untyped) }
      def mark(type)
        e621.blips.mark(id, type)
      end

      sig { returns(String) }
      def undelete
        e621.blips.undelete(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.blips.update(id, **options)
      end
    end
  end
end
