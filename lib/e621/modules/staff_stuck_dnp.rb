# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffStuckDnp < Base
      sig { params(query: String).returns(String) }
      def create(query)
        client.staff_stuck_dnp_create(stuck_dnp: { query: query })
      end
    end
  end
end
