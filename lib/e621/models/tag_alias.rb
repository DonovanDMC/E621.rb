# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class TagAlias < Base
      schema("TagAlias")

      sig { returns(NilClass) }
      def approve
        e621.tag_aliases.approve(id)
      end

      sig { returns(NilClass) }
      def reject
        e621.tag_aliases.reject(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.tag_aliases.update(id, **options)
      end
    end
  end
end
