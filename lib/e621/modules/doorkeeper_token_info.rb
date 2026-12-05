# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class DoorkeeperTokenInfo < Base
      sig { returns(T.untyped) }
      def get
        client.doorkeeper_token_info_show
      end
    end
  end
end
