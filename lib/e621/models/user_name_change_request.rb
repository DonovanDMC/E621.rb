# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class UserNameChangeRequest < Base
      schema("UserNameChangeRequest")

      sig { returns(String) }
      def delete
        e621.user_name_change_requests.delete(id)
      end
    end
  end
end
