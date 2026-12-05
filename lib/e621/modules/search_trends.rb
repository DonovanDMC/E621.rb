# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class SearchTrends < Base
      sig { returns(T.untyped) }
      def clear_cache
        client.search_trends_clear_cache
      end

      sig { params(options: T.untyped).returns(T::Array[Models::SearchTrend]) }
      def list(**options)
        wrap(Models::SearchTrend, client.search_trends_index(**options))
      end

      sig { returns(T::Array[Models::RisingSearchTrend]) }
      def list_rising
        wrap(Models::RisingSearchTrend, client.search_trends_rising)
      end

      sig { params(id: Integer).returns(T.untyped) }
      def purge(id)
        client.search_trends_purge(id)
      end

      sig { params(tag: T.nilable(String)).returns(T.untyped) }
      def track(tag = nil)
        client.search_trends_track(tag: tag)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def update_settings(**options)
        client.search_trends_update_settings(search_trend_settings: options)
      end
    end
  end
end
