# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class DoorkeeperOpenidConnectUserinfo < Base
      sig { returns(T.untyped) }
      def get
        client.doorkeeper_openid_connect_userinfo_show
      end
    end
  end
end
