# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffWikiVersions < Base
      sig { params(id: Integer).returns(Models::StaffWikiVersion) }
      def get(id)
        wrap(Models::StaffWikiVersion, client.staff_wiki_versions_show(id))
      end

      sig { params(options: T.untyped).returns(T::Array[Models::StaffWikiVersion]) }
      def search(**options)
        wrap(Models::StaffWikiVersion, client.staff_wiki_versions_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
