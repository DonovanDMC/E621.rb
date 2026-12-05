# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class PostVersion < Base
      schema("PostVersion")

      sig { returns(String) }
      def hide
        e621.post_versions.hide(id)
      end

      sig { returns(NilClass) }
      def revert_to
        e621.posts.revert(post_id, id)
      end

      sig { returns(NilClass) }
      def undo
        e621.post_versions.undo(id)
      end

      sig { returns(String) }
      def unhide
        e621.post_versions.unhide(id)
      end
    end
  end
end
