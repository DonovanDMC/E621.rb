# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class IpBans < Base
      sig { params(options: T.untyped).returns(Models::IPBan) }
      def create(**options)
        wrap(Models::IPBan, client.ip_bans_create(ip_ban: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.ip_bans_destroy(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::IPBan]) }
      def search(**options)
        wrap(Models::IPBan, client.ip_bans_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
