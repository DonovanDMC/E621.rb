# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffIpAddrs < Base
      sig { params(options: T.untyped).returns(T.untyped) }
      def export(**options)
        client.staff_ip_addrs_export(search: options)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def search(**options)
        client.staff_ip_addrs_index(search: options)
      end
    end
  end
end
