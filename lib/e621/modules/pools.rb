# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Pools < Base
      sig { params(pool_id: Integer, post_id: Integer).returns(Models::Pool) }
      def add_post(pool_id, post_id)
        wrap(Models::Pool, client.pool_elements_create(pool_id: pool_id, post_id: post_id))
      end

      sig { params(options: T.untyped).returns(Models::Pool) }
      def create(**options)
        wrap(Models::Pool, client.pools_create(pool: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.pools_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::Pool)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::Pool, client.pools_show(id))
        end
      end

      sig { returns(T.untyped) }
      def get_recent
        client.pool_elements_recent
      end

      sig { params(pool_id: Integer, post_id: Integer).returns(NilClass) }
      def remove_post(pool_id, post_id)
        client.pool_elements_destroy(pool_id: pool_id, post_id: post_id)
        nil
      end

      sig { params(id: Integer, version_id: Integer).returns(NilClass) }
      def revert(id, version_id)
        client.pools_revert(id, version_id: version_id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Pool]) }
      def search(**options)
        wrap(Models::Pool, client.pools_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.pools_update(id, pool: options)
        nil
      end
    end
  end
end
