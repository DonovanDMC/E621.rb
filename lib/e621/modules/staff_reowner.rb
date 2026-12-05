# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffReowner < Base
      sig { params(options: T.untyped).returns(String) }
      def create(**options)
        client.staff_reowner_create(reowner: options)
      end
    end
  end
end
