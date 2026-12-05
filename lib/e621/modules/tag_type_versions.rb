# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class TagTypeVersions < Base
      sig { params(options: T.untyped).returns(T::Array[Models::TagTypeVersion]) }
      def search(**options)
        wrap(Models::TagTypeVersion, client.tag_type_versions_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
