# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class SearchTrendHourlies < Base
      sig { params(options: T.untyped).returns(T::Array[Models::SearchTrendHourly]) }
      def search(**options)
        wrap(Models::SearchTrendHourly, client.search_trend_hourlies_index(**prefix(options, :search, %i[limit page hour])))
      end
    end
  end
end
