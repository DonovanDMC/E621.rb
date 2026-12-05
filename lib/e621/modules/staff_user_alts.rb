# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffUserAlts < Base
      sig { params(user_id: Integer).returns(T::Array[Models::UserAlt]) }
      def get(user_id)
        wrap(Models::UserAlt, client.staff_user_alts_show(user_id: user_id))
      end
    end
  end
end
