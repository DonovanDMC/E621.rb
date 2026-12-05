# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class DoorkeeperOpenidConnectDiscovery < Base
      sig { returns(T.untyped) }
      def keys
        client.doorkeeper_openid_connect_discovery_keys
      end

      sig { returns(T.untyped) }
      def provider
        client.doorkeeper_openid_connect_discovery_provider
      end
    end
  end
end
