# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Health < Base
      sig { returns(String) }
      def get
        client.health_index
      end
    end
  end
end
