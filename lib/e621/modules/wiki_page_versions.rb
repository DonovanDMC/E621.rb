# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class WikiPageVersions < Base
      sig { params(id: Integer).returns(T.nilable(Models::WikiPageVersion)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::WikiPageVersion, client.wiki_page_versions_show(id))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::WikiPageVersion]) }
      def search(**options)
        wrap(Models::WikiPageVersion, client.wiki_page_versions_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
