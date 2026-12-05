# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Comment < Base
      schema("Comment")

      sig { params(score: T.untyped, no_unvote: T.nilable(T::Boolean)).returns(T.untyped) }
      def create_vote(score, no_unvote = nil)
        e621.comment_votes.create(id, score, no_unvote)
      end

      sig { returns(NilClass) }
      def delete
        e621.comments.delete(id)
      end

      sig { returns(Models::Comment) }
      def hide
        e621.comments.hide(id)
      end

      sig { params(type: T.untyped).returns(T.untyped) }
      def mark(type)
        e621.comments.mark(id, type)
      end

      sig { returns(Models::Comment) }
      def unhide
        e621.comments.unhide(id)
      end

      sig { returns(NilClass) }
      def unvote
        e621.comment_votes.unvote(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.comments.update(id, **options)
      end
    end
  end
end
