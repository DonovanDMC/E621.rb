# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class SearchTrendBlacklists < Base
      sig { params(options: T.untyped).returns(Models::SearchTrendBlacklist) }
      def create(**options)
        wrap(Models::SearchTrendBlacklist, client.search_trend_blacklists_create(search_trend_blacklist: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.search_trend_blacklists_destroy(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::SearchTrendBlacklist]) }
      def search(**options)
        wrap(Models::SearchTrendBlacklist, client.search_trend_blacklists_index(**options))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.search_trend_blacklists_update(id, search_trend_blacklist: options)
        nil
      end
    end
  end
end
