# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class SavedSearches < Base
      sig { returns(T.untyped) }
      def badge
        client.saved_searches_badge
      end

      sig { params(options: T.untyped).returns(Models::SavedSearch) }
      def create(**options)
        wrap(Models::SavedSearch, client.saved_searches_create(saved_search: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.saved_searches_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::SavedSearch)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::SavedSearch, client.saved_searches_show(id))
        end
      end

      sig { returns(T::Array[Models::SavedSearch]) }
      def list
        wrap(Models::SavedSearch, client.saved_searches_index)
      end

      sig { returns(NilClass) }
      def mark_all_seen
        client.saved_searches_mark_all_seen
        nil
      end

      sig { params(id: Integer, options: T.untyped).returns(Models::SavedSearch) }
      def update(id, **options)
        wrap(Models::SavedSearch, client.saved_searches_update(id, saved_search: options))
      end
    end
  end
end
