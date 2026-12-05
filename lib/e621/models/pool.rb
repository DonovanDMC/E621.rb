# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Pool < Base
      schema("Pool")

      sig { params(post_id: Integer).returns(Models::Pool) }
      def add_post(post_id)
        e621.pools.add_post(id, post_id)
      end

      sig { returns(NilClass) }
      def delete
        e621.pools.delete(id)
      end

      sig { params(post_id: Integer).returns(NilClass) }
      def remove_post(post_id)
        e621.pools.remove_post(id, post_id)
      end

      sig { params(version_id: Integer).returns(NilClass) }
      def revert(version_id)
        e621.pools.revert(id, version_id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.pools.update(id, **options)
      end
    end
  end
end
