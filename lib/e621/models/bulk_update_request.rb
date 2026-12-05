# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class BulkUpdateRequest < Base
      schema("BulkUpdateRequest")

      sig { returns(NilClass) }
      def approve
        e621.bulk_update_requests.approve(id)
      end

      sig { returns(NilClass) }
      def reject
        e621.bulk_update_requests.reject(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.bulk_update_requests.update(id, **options)
      end
    end
  end
end
