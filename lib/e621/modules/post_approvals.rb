# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class PostApprovals < Base
      sig { params(post_id: Integer).returns(NilClass) }
      def create(post_id)
        # 201 returns an empty object
        client.staff_post_approvals_create(post_id: post_id)
        nil
      end

      sig { params(post_id: Integer).returns(NilClass) }
      def delete(post_id)
        client.staff_post_approvals_destroy(post_id: post_id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::PostApproval]) }
      def search(**options)
        wrap(Models::PostApproval, client.post_approvals_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
