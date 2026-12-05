# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class IPBan < Base
      schema("IPBan")

      sig { returns(NilClass) }
      def delete
        e621.ip_bans.delete(id)
      end
    end
  end
end
