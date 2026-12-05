# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class EmailBlacklist < Base
      schema("EmailBlacklist")

      sig { returns(NilClass) }
      def delete
        e621.email_blacklists.delete(id)
      end
    end
  end
end
