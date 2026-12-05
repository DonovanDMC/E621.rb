# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class TagImplication < Base
      schema("TagImplication")

      sig { returns(NilClass) }
      def approve
        e621.tag_implications.approve(id)
      end

      sig { returns(NilClass) }
      def reject
        e621.tag_implications.reject(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.tag_implications.update(id, **options)
      end
    end
  end
end
