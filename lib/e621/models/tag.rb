# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Tag < Base
      schema("Tag")

      sig { returns(NilClass) }
      def delete
        e621.tags.delete(id)
      end

      sig { returns(Models::TagCorrection) }
      def get_correction
        e621.tag_corrections.get(id)
      end

      sig { returns(T::Array[Models::TagPreview]) }
      def preview
        e621.tags.preview(name)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.tags.update(id, **options)
      end
    end
  end
end
