# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class CommentVote < Base
      schema("CommentVote")

      sig { returns(NilClass) }
      def delete
        e621.comment_votes.unvote(comment_id)
      end

      sig { returns(NilClass) }
      def lock
        e621.comment_votes.lock([id])
      end

      sig { returns(NilClass) }
      def staff_delete
        e621.comment_votes.delete([id])
      end
    end
  end
end
