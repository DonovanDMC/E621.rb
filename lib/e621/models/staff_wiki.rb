# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class StaffWiki < Base
      schema("StaffWiki")

      sig { returns(Models::StaffWiki) }
      def claim
        e621.staff_wikis.claim(id)
      end

      sig { returns(NilClass) }
      def delete
        e621.staff_wikis.delete(id)
      end

      sig { returns(Models::StaffWiki) }
      def unclaim
        e621.staff_wikis.unclaim(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.staff_wikis.update(id, **options)
      end
    end
  end
end
