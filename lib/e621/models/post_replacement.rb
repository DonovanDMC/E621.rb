# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class PostReplacement < Base
      schema("PostReplacement")

      sig { returns(NilClass) }
      def approve
        e621.post_replacements.approve(id)
      end

      sig { returns(NilClass) }
      def delete
        e621.post_replacements.delete(id)
      end

      sig { returns(Models::Post) }
      def promote
        e621.post_replacements.promote(id)
      end

      sig { returns(NilClass) }
      def reject
        e621.post_replacements.reject(id)
      end

      sig { returns(NilClass) }
      def toggle_penalize
        e621.post_replacements.toggle_penalize(id)
      end
    end
  end
end
