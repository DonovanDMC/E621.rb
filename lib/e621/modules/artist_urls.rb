# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class ArtistUrls < Base
      sig { params(options: T.untyped).returns(T::Array[Models::ArtistURL]) }
      def search(**options)
        wrap(Models::ArtistURL, client.artist_urls_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
