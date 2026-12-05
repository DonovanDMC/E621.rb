# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Stats < Base
      sig { returns(T.untyped) }
      def get
        client.stats_index
      end
    end
  end
end
