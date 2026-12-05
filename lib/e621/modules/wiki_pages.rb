# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class WikiPages < Base
      sig { params(options: T.untyped).returns(Models::WikiPage) }
      def create(**options)
        wrap(Models::WikiPage, client.wiki_pages_create(wiki_page: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.wiki_pages_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::WikiPage)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::WikiPage, client.wiki_pages_show(id))
        end
      end

      sig { params(id: Integer, version_id: Integer).returns(NilClass) }
      def revert(id, version_id)
        client.wiki_pages_revert(id, version_id: version_id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::WikiPage]) }
      def search(**options)
        wrap(Models::WikiPage, client.wiki_pages_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.wiki_pages_update(id, wiki_page: options)
        nil
      end
    end
  end
end
