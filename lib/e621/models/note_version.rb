# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class NoteVersion < Base
      schema("NoteVersion")

      sig { returns(NilClass) }
      def revert_to
        e621.notes.revert(note_id, id)
      end
    end
  end
end
