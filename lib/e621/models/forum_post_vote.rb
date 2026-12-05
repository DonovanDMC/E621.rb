# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class ForumPostVote < Base
      schema("ForumPostVote")

      sig { returns(NilClass) }
      def delete
        e621.forum_post_votes.delete(id)
      end
    end
  end
end
