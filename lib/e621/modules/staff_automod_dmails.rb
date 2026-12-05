# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffAutomodDMails < Base
      sig { params(id: Integer).returns(T.nilable(Models::DMail)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::DMail, client.staff_automod_dmails_show(id))
        end
      end

      sig { params(id: Integer).returns(NilClass) }
      def mark_read(id)
        client.staff_automod_dmails_mark_as_read(id)
        nil
      end

      sig { params(id: Integer).returns(NilClass) }
      def mark_unread(id)
        client.staff_automod_dmails_mark_as_unread(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::DMail]) }
      def search(**options)
        wrap(Models::DMail, client.staff_automod_dmails_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
