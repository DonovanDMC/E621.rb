# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Takedown < Base
      schema("Takedown")

      sig { params(post_ids: T::Array[Integer]).returns(T.untyped) }
      def add_by_ids(post_ids)
        e621.takedowns.add_by_ids(id, post_ids)
      end

      sig { params(tags: T::Array[String]).returns(T.untyped) }
      def add_by_tags(tags)
        e621.takedowns.add_by_tags(id, tags)
      end

      sig { returns(T.untyped) }
      def clear_posts
        e621.takedowns.clear_posts(id)
      end

      sig { params(tags: String).returns(T.untyped) }
      def count_matching_posts(tags)
        e621.takedowns.count_matching_posts(id, tags)
      end

      sig { returns(NilClass) }
      def delete
        e621.takedowns.delete(id)
      end

      sig { params(post_ids: T::Array[Integer]).returns(NilClass) }
      def remove_by_ids(post_ids)
        e621.takedowns.remove_by_ids(id, post_ids)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.takedowns.update(id, **options)
      end
    end
  end
end
