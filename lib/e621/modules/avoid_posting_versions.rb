# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class AvoidPostingVersions < Base
      sig { params(options: T.untyped).returns(T::Array[Models::AvoidPostingVersion]) }
      def search(**options)
        wrap(Models::AvoidPostingVersion, client.avoid_posting_versions_index(**prefix(options, :search, %i[limit page])) || [])
      end
    end
  end
end
