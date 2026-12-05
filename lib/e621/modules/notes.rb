# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Notes < Base
      sig { params(options: T.untyped).returns(Models::Note) }
      def create(**options)
        wrap(Models::Note, client.notes_create(note: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.notes_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::Note)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::Note, client.notes_show(id))
        end
      end

      sig { params(id: Integer, version_id: Integer).returns(NilClass) }
      def revert(id, version_id)
        client.notes_revert(id, version_id: version_id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Note]) }
      def search(**options)
        wrap(Models::Note, client.notes_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.notes_update(id, note: options)
        nil
      end
    end
  end
end
