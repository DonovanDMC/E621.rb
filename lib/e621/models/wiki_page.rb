# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class WikiPage < Base
      schema("WikiPage")

      sig { returns(NilClass) }
      def delete
        e621.wiki_pages.delete(id)
      end

      sig { params(version_id: Integer).returns(NilClass) }
      def revert(version_id)
        e621.wiki_pages.revert(id, version_id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.wiki_pages.update(id, **options)
      end
    end
  end
end
