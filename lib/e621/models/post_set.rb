# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class PostSet < Base
      schema("PostSet")

      sig { params(post_ids: T::Array[Integer]).returns(Models::PostSet) }
      def add_posts(post_ids)
        e621.post_sets.add_posts(id, post_ids)
      end

      sig { returns(NilClass) }
      def delete
        e621.post_sets.delete(id)
      end

      sig { params(post_ids: T::Array[Integer]).returns(Models::PostSet) }
      def remove_posts(post_ids)
        e621.post_sets.remove_posts(id, post_ids)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.post_sets.update(id, **options)
      end

      sig { params(post_ids: T::Array[Integer]).returns(Models::PostSet) }
      def update_posts(post_ids)
        e621.post_sets.update_posts(id, post_ids)
      end
    end
  end
end
