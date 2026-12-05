# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class NewsUpdates < Base
      sig { params(options: T.untyped).returns(Models::NewsUpdate) }
      def create(**options)
        wrap(Models::NewsUpdate, client.news_updates_create(news_update: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.news_updates_destroy(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::NewsUpdate]) }
      def search(**options)
        wrap(Models::NewsUpdate, client.news_updates_index(**options))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.news_updates_update(id, news_update: options)
        nil
      end
    end
  end
end
