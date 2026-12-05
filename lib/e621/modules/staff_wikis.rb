# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffWikis < Base
      sig { params(id: Integer).returns(Models::StaffWiki) }
      def claim(id)
        wrap(Models::StaffWiki, client.staff_wikis_claim(id))
      end

      sig { params(options: T.untyped).returns(Models::StaffWiki) }
      def create(**options)
        wrap(Models::StaffWiki, client.staff_wikis_create(staff_wiki: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.staff_wikis_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(Models::StaffWiki) }
      def get(id)
        wrap(Models::StaffWiki, client.staff_wikis_show(id))
      end

      sig { params(id: Integer, version_id: Integer).returns(NilClass) }
      def revert(id, version_id)
        client.staff_wikis_revert(id, version_id: version_id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::StaffWiki]) }
      def search(**options)
        wrap(Models::StaffWiki, client.staff_wikis_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(Models::StaffWiki) }
      def unclaim(id)
        wrap(Models::StaffWiki, client.staff_wikis_unclaim(id))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.staff_wikis_update(id, staff_wiki: options)
        nil
      end
    end
  end
end
