# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class WikiPageVersion < Base
      schema("WikiPageVersion")

      sig { returns(NilClass) }
      def revert_to
        e621.wiki_pages.revert(wiki_page_id, id)
      end
    end
  end
end
