# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffFiles < Base
      sig { params(options: T.untyped).returns(Models::StaffFile) }
      def create(**options)
        wrap(Models::StaffFile, client.staff_files_create(staff_file: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.staff_files_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(Models::StaffFile) }
      def get(id)
        wrap(Models::StaffFile, client.staff_files_show(id))
      end

      sig { params(options: T.untyped).returns(T::Array[Models::StaffFile]) }
      def search(**options)
        wrap(Models::StaffFile, client.staff_files_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.staff_files_update(id, staff_file: options)
        nil
      end
    end
  end
end
