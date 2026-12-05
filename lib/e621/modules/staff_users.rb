# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffUsers < Base
      sig { params(id: Integer, options: T.untyped).returns(String) }
      def update(id, **options)
        client.staff_users_update(id, user: options)
      end
    end
  end
end
