# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Artists < Base
      sig { params(options: T.untyped).returns(Models::Artist) }
      def create(**options)
        wrap(Models::Artist, client.artists_create(artist: options))
      end

      sig { params(id_or_name: T.any(String, Integer)).returns(NilClass) }
      def delete(id_or_name)
        client.artists_destroy(id_or_name)
        nil
      end

      sig { params(id_or_name: T.any(Integer, String)).returns(T.nilable(Models::Artist)) }
      def get(id_or_name)
        nil_on_not_found do
          wrap(Models::Artist, client.artists_show(id_or_name))
        end
      end

      # Like +Artists.get+, but always looks up by name, even if it's numeric.
      sig { params(name: String).returns(T.nilable(Models::Artist)) }
      def get_by_name(name)
        nil_on_not_found do
          wrap(Models::Artist, client.artists_show_or_new(name: name))
        end
      end

      sig { params(id_or_name: T.any(Integer, String), version_id: Integer).returns(NilClass) }
      def revert(id_or_name, version_id)
        client.artists_revert(id_or_name, version_id: version_id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Artist]) }
      def search(**options)
        wrap(Models::Artist, client.artists_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id_or_name: T.any(String, Integer), options: T.untyped).returns(NilClass) }
      def update(id_or_name, **options)
        client.artists_update(id_or_name, artist: options)
        nil
      end
    end
  end
end
