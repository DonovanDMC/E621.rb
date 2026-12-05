# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Takedowns < Base
      sig { params(id: Integer, post_ids: T::Array[Integer]).returns(T.untyped) }
      def add_by_ids(id, post_ids)
        client.takedowns_add_by_ids(id, post_ids: post_ids.join(" "))
      end

      sig { params(id: Integer, tags: T::Array[String]).returns(T.untyped) }
      def add_by_tags(id, tags)
        client.takedowns_add_by_tags(id, post_tags: tags.join(" "))
      end

      sig { params(id: Integer).returns(T.untyped) }
      def clear_posts(id)
        client.takedowns_clear_posts(id)
      end

      sig { params(id: Integer, tags: String).returns(T.untyped) }
      def count_matching_posts(id, tags)
        client.takedowns_count_matching_posts(id, post_tags: tags)
      end

      sig { params(options: T.untyped).returns(Models::Takedown) }
      def create(**options)
        wrap(Models::Takedown, client.takedowns_create(takedown: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.takedowns_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::Takedown)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::Takedown, client.takedowns_show(id))
        end
      end

      sig { params(id: Integer, post_ids: T::Array[Integer]).returns(NilClass) }
      def remove_by_ids(id, post_ids)
        client.takedowns_remove_by_ids(id, post_ids: post_ids.join(" "))
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Takedown]) }
      def search(**options)
        wrap(Models::Takedown, client.takedowns_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.takedowns_update(id, **options)
        nil
      end
    end
  end
end
