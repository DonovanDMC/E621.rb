# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class PostFlag < Base
      schema("PostFlag")

      sig { returns(Models::PostFlag) }
      def clear_note
        e621.post_flags.clear_note(id)
      end

      sig { returns(T.untyped) }
      def resolve
        e621.post_flags.resolve(post_id)
      end
    end
  end
end
