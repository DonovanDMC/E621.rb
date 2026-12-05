# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class RelatedTags < Base
      sig { params(options: T.untyped).returns(T.untyped) }
      def bulk(**options)
        client.related_tags_bulk(**options)
      end
    end
  end
end
