# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class PostVote < Base
      schema("PostVote")

      sig { returns(NilClass) }
      def delete
        e621.post_votes.unvote(post_id)
      end

      sig { returns(NilClass) }
      def lock
        e621.post_votes.lock([id])
      end

      sig { returns(NilClass) }
      def staff_delete
        e621.post_votes.delete([id])
      end
    end
  end
end
