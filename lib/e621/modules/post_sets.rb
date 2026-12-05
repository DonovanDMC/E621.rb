# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class PostSets < Base
      sig { params(id: Integer, post_ids: T::Array[Integer]).returns(Models::PostSet) }
      def add_posts(id, post_ids)
        wrap(Models::PostSet, client.post_sets_add_posts(id, post_ids: post_ids))
      end

      sig { params(options: T.untyped).returns(Models::PostSet) }
      def create(**options)
        wrap(Models::PostSet, client.post_sets_create(post_set: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.post_sets_destroy(id)
        nil
      end

      sig { returns(T.untyped) }
      def for_select
        client.post_sets_for_select
      end

      sig { params(id: Integer).returns(T.nilable(Models::PostSet)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::PostSet, client.post_sets_show(id))
        end
      end

      sig { params(id: Integer).returns(Models::PostSet) }
      def post_list(id)
        wrap(Models::PostSet, client.post_sets_post_list(id))
      end

      sig { params(id: Integer, post_ids: T::Array[Integer]).returns(Models::PostSet) }
      def remove_posts(id, post_ids)
        wrap(Models::PostSet, client.post_sets_remove_posts(id, post_ids: post_ids))
      end

      sig { params(options: T.untyped).returns(T::Array[Models::PostSet]) }
      def search(**options)
        wrap(Models::PostSet, client.post_sets_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.post_sets_update(id, post_set: options)
        nil
      end

      # Replaces the set's posts.
      sig { params(id: Integer, post_ids: T::Array[Integer]).returns(Models::PostSet) }
      def update_posts(id, post_ids)
        wrap(Models::PostSet, client.post_sets_update_posts(id, post_set: { post_ids_string: post_ids.join(" ") }))
      end
    end
  end
end
