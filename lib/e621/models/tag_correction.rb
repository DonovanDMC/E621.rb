# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class TagCorrection < Base
      schema("TagCorrection")

      sig { returns(String) }
      def correct
        e621.tag_corrections.correct(tag[:id])
      end
    end
  end
end
