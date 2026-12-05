# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffExceptionLogs < Base
      sig { params(id: Integer).returns(Models::ExceptionLog) }
      def get(id)
        wrap(Models::ExceptionLog, client.staff_exceptions_show(id))
      end

      sig { params(options: T.untyped).returns(T::Array[Models::ExceptionLog]) }
      def search(**options)
        wrap(Models::ExceptionLog, client.staff_exceptions_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
