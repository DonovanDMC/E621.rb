# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffDMails < Base
      sig { params(user_id: Integer, id: Integer).returns(T.nilable(Models::DMail)) }
      def get(user_id, id)
        nil_on_not_found do
          wrap(Models::DMail, client.staff_dmails_show(id, user_id))
        end
      end

      sig { params(user_id: Integer).returns(T::Array[Models::DMail]) }
      def search(user_id)
        wrap(Models::DMail, client.staff_dmails_index(user_id))
      end
    end
  end
end
