# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffVoteTrends < Base
      # Each result is a hash of trend and scores.
      sig { params(options: T.untyped).returns(T::Array[T::Hash[Symbol, T.untyped]]) }
      def get(**options)
        # the spec has it as [trend, scores] pairs, flattened into one array
        T.unsafe(client).staff_vote_trends_index(**options).each_slice(2).map { |trend, scores| { trend: trend, scores: scores } }
      end
    end
  end
end
