# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class PostDisapprovals < Base
      sig { params(options: T.untyped).returns(Models::PostDisapproval) }
      def create(**options)
        wrap(Models::PostDisapproval, client.staff_post_disapprovals_create(post_disapproval: options))
      end

      sig { params(options: T.untyped).returns(T::Array[Models::PostDisapproval]) }
      def search(**options)
        wrap(Models::PostDisapproval, client.staff_post_disapprovals_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
