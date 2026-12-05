# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Tags < Base
      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.tags_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::Tag)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::Tag, client.tags_show(id))
        end
      end

      sig { params(tags: String).returns(T::Array[Models::TagPreview]) }
      def preview(tags)
        wrap(Models::TagPreview, client.tags_preview(tags: tags))
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Tag]) }
      def search(**options)
        wrap(Models::Tag, client.tags_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.tags_update(id, tag: options)
        nil
      end
    end
  end
end
