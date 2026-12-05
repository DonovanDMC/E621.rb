# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class PoolVersion < Base
      schema("PoolVersion")

      sig { returns(NilClass) }
      def revert_to
        e621.pools.revert(pool_id, id)
      end
    end
  end
end
