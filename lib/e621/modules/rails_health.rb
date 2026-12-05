# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class RailsHealth < Base
      sig { returns(T.untyped) }
      def get
        client.rails_health_show
      end
    end
  end
end
