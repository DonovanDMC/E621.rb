# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class TagImplications < Base
      sig { params(id: Integer).returns(NilClass) }
      def approve(id)
        client.tag_implications_approve(id)
        nil
      end

      sig { params(options: T.untyped).returns(String) }
      def create(**options)
        client.tag_implication_requests_create(tag_implication_request: options)
      end

      sig { params(id: Integer).returns(T.nilable(Models::TagImplication)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::TagImplication, client.tag_implications_show(id))
        end
      end

      sig { params(id: Integer).returns(NilClass) }
      def reject(id)
        client.tag_implications_destroy(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::TagImplication]) }
      def search(**options)
        wrap(Models::TagImplication, client.tag_implications_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(NilClass) }
      def undo(id)
        client.tag_implications_undo(id)
        nil
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.tag_implications_update(id, tag_implication: options)
        nil
      end
    end
  end
end
