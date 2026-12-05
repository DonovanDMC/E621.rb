# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class TagSubscription < Base
      schema("TagSubscription")

      sig { returns(NilClass) }
      def delete
        e621.tag_subscriptions.delete(id)
      end
    end
  end
end
