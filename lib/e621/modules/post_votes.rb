# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class PostVotes < Base
      sig { params(id: Integer, score: T.untyped, no_unvote: T.nilable(T::Boolean)).returns(T.untyped) }
      def create(id, score, no_unvote = nil)
        client.post_votes_create(id, no_unvote: no_unvote, score: score)
      end

      sig { params(ids: T::Array[Integer]).returns(NilClass) }
      def delete(ids)
        client.post_votes_delete(ids: ids.join(","))
        nil
      end

      sig { params(ids: T::Array[Integer]).returns(NilClass) }
      def lock(ids)
        client.post_votes_lock(ids: ids.join(","))
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::PostVote]) }
      def search(**options)
        wrap(Models::PostVote, client.post_votes_index(**options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def unvote(id)
        client.post_votes_destroy(id)
        nil
      end
    end
  end
end
