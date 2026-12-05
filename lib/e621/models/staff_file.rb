# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class StaffFile < Base
      schema("StaffFile")

      sig { returns(NilClass) }
      def delete
        e621.staff_files.delete(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.staff_files.update(id, **options)
      end
    end
  end
end
