# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class DMail < Base
      schema("DMail")

      sig { returns(NilClass) }
      def delete
        e621.dmails.delete(id)
      end

      sig { returns(NilClass) }
      def mark_read
        e621.dmails.mark_read(id)
      end

      sig { returns(NilClass) }
      def mark_unread
        e621.dmails.mark_unread(id)
      end

      sig { params(words: String).returns(NilClass) }
      def update_filter(words)
        e621.users.update_dmail_filter(id, words)
      end
    end
  end
end
