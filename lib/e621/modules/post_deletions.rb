# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class PostDeletions < Base
      sig { params(id: Integer).returns(T.nilable(Models::PostDeletion)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::PostDeletion, client.post_deletions_show(id))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::PostDeletion]) }
      def search(**options)
        wrap(Models::PostDeletion, client.post_deletions_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
