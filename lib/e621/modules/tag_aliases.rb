# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class TagAliases < Base
      sig { params(id: Integer).returns(NilClass) }
      def approve(id)
        client.tag_aliases_approve(id)
        nil
      end

      sig { params(options: T.untyped).returns(String) }
      def create(**options)
        client.tag_alias_requests_create(tag_alias_request: options)
      end

      sig { params(id: Integer).returns(T.nilable(Models::TagAlias)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::TagAlias, client.tag_aliases_show(id))
        end
      end

      sig { params(id: Integer).returns(NilClass) }
      def reject(id)
        client.tag_aliases_destroy(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::TagAlias]) }
      def search(**options)
        wrap(Models::TagAlias, client.tag_aliases_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(NilClass) }
      def undo(id)
        client.tag_aliases_undo(id)
        nil
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.tag_aliases_update(id, tag_alias: options)
        nil
      end
    end
  end
end
