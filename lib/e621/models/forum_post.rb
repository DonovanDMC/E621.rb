# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class ForumPost < Base
      schema("ForumPost")

      sig { returns(NilClass) }
      def delete
        e621.forum_posts.delete(id)
      end

      sig { returns(Models::ForumPost) }
      def hide
        e621.forum_posts.hide(id)
      end

      sig { params(type: T.untyped).returns(T.untyped) }
      def mark(type)
        e621.forum_posts.mark(id, type)
      end

      sig { returns(Models::ForumPost) }
      def unhide
        e621.forum_posts.unhide(id)
      end

      sig { returns(NilClass) }
      def unvote
        e621.forum_post_votes.delete(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.forum_posts.update(id, **options)
      end

      sig { params(score: T.untyped).returns(T.untyped) }
      def vote(score)
        e621.forum_post_votes.create(id, score)
      end

      sig { returns(T::Array[Models::ForumPostVote]) }
      def votes
        e621.forum_post_votes.list(id)
      end
    end
  end
end
