# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class BulkUpdateRequests < Base
      sig { params(id: Integer).returns(NilClass) }
      def approve(id)
        client.bulk_update_requests_approve(id)
        nil
      end

      sig { params(options: T.untyped).returns(Models::BulkUpdateRequest) }
      def create(**options)
        wrap(Models::BulkUpdateRequest, client.bulk_update_requests_create(bulk_update_request: options))
      end

      sig { params(id: Integer).returns(T.nilable(Models::BulkUpdateRequest)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::BulkUpdateRequest, client.bulk_update_requests_show(id))
        end
      end

      sig { params(id: Integer).returns(NilClass) }
      def reject(id)
        client.bulk_update_requests_destroy(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::BulkUpdateRequest]) }
      def search(**options)
        wrap(Models::BulkUpdateRequest, client.bulk_update_requests_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.bulk_update_requests_update(id, bulk_update_request: options)
        nil
      end
    end
  end
end
