# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class PoolVersions < Base
      sig { params(options: T.untyped).returns(T::Array[Models::PoolVersion]) }
      def search(**options)
        wrap(Models::PoolVersion, client.pool_versions_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
