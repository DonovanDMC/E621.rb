# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class SearchTrendBlacklist < Base
      schema("SearchTrendBlacklist")

      sig { returns(NilClass) }
      def delete
        e621.search_trend_blacklists.delete(id)
      end

      sig { returns(T.untyped) }
      def purge
        e621.search_trends.purge(id)
      end
    end
  end
end
