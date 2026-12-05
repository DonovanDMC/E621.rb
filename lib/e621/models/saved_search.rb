# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class SavedSearch < Base
      schema("SavedSearch")

      sig { returns(NilClass) }
      def delete
        e621.saved_searches.delete(id)
      end

      sig { params(options: T.untyped).returns(Models::SavedSearch) }
      def update(**options)
        e621.saved_searches.update(id, **options)
      end
    end
  end
end
