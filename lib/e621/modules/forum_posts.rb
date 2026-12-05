# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class ForumPosts < Base
      sig { params(options: T.untyped).returns(Models::ForumPost) }
      def create(**options)
        wrap(Models::ForumPost, client.forum_posts_create(forum_post: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.forum_posts_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::ForumPost)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::ForumPost, client.forum_posts_show(id))
        end
      end

      sig { params(id: Integer).returns(Models::ForumPost) }
      def hide(id)
        wrap(Models::ForumPost, client.forum_posts_hide(id))
      end

      sig { params(id: Integer, type: T.untyped).returns(T.untyped) }
      def mark(id, type)
        client.forum_posts_warning(id, record_type: type)
      end

      sig { params(options: T.untyped).returns(T::Array[Models::ForumPost]) }
      def search(**options)
        wrap(Models::ForumPost, client.forum_posts_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(Models::ForumPost) }
      def unhide(id)
        wrap(Models::ForumPost, client.forum_posts_unhide(id))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.forum_posts_update(id, forum_post: options)
        nil
      end
    end
  end
end
