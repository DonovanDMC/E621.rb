# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class TagSubscriptions < Base
      # Subscribe to one or more tags. Tags that couldn't be subscribed to are listed in `skipped`.
      sig { params(tags: T.any(String, T::Array[String])).returns(T::Hash[Symbol, T.untyped]) }
      def create(tags)
        data = client.tag_subscriptions_create(tag_names: tags.is_a?(Array) ? tags.join(" ") : tags)
        data.merge(added: wrap(Models::TagSubscription, data[:added]))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.tag_subscriptions_destroy(id)
        nil
      end

      sig { returns(T::Array[Models::TagSubscription]) }
      def list
        wrap(Models::TagSubscription, client.tag_subscriptions_index)
      end
    end
  end
end
