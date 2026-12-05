# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class ForumPostVotes < Base
      sig { params(id: Integer, score: Integer).returns(T.untyped) }
      def create(id, score)
        client.forum_post_votes_create(id, forum_post_vote: { score: score })
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.forum_post_votes_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T::Array[Models::ForumPostVote]) }
      def list(id)
        wrap(Models::ForumPostVote, client.forum_post_votes_show(id))
      end
    end
  end
end
