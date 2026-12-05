# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class StaffNote < Base
      schema("StaffNote")

      sig { returns(Models::StaffNote) }
      def delete
        e621.staff_notes.delete(id)
      end

      sig { returns(Models::StaffNote) }
      def undelete
        e621.staff_notes.undelete(id)
      end

      sig { params(options: T.untyped).returns(Models::StaffNote) }
      def update(**options)
        e621.staff_notes.update(id, **options)
      end
    end
  end
end
