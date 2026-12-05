# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class NoteVersions < Base
      sig { params(options: T.untyped).returns(T::Array[Models::NoteVersion]) }
      def search(**options)
        wrap(Models::NoteVersion, client.note_versions_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
