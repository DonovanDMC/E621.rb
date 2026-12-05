# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class ArtistVersions < Base
      sig { params(options: T.untyped).returns(T::Array[Models::ArtistVersion]) }
      def search(**options)
        wrap(Models::ArtistVersion, client.artist_versions_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
