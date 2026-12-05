# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffNotes < Base
      sig { params(options: T.untyped).returns(Models::StaffNote) }
      def create(**options)
        wrap(Models::StaffNote, client.staff_notes_create(staff_note: options))
      end

      sig { params(id: Integer).returns(Models::StaffNote) }
      def delete(id)
        wrap(Models::StaffNote, client.staff_notes_delete(id))
      end

      sig { params(id: Integer).returns(T.nilable(Models::StaffNote)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::StaffNote, client.staff_notes_show(id))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::StaffNote]) }
      def search(**options)
        wrap(Models::StaffNote, client.staff_notes_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(Models::StaffNote) }
      def undelete(id)
        wrap(Models::StaffNote, client.staff_notes_undelete(id))
      end

      sig { params(id: Integer, options: T.untyped).returns(Models::StaffNote) }
      def update(id, **options)
        wrap(Models::StaffNote, client.staff_notes_update(id, staff_note: options))
      end
    end
  end
end
