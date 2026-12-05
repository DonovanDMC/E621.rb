# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Note < Base
      schema("Note")

      sig { returns(NilClass) }
      def delete
        e621.notes.delete(id)
      end

      sig { params(version_id: Integer).returns(NilClass) }
      def revert(version_id)
        e621.notes.revert(id, version_id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.notes.update(id, **options)
      end
    end
  end
end
