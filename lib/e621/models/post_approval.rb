# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class PostApproval < Base
      schema("PostApproval")

      sig { returns(NilClass) }
      def delete
        e621.post_approvals.delete(id)
      end
    end
  end
end
