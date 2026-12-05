# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Posts < Base
      sig { params(id: Integer).returns(String) }
      def ai_check(id)
        client.staff_post_posts_ai_check(id)
      end

      sig { params(id: Integer, other_post_id: Integer).returns(NilClass) }
      def copy_notes(id, other_post_id)
        client.posts_copy_notes(id, other_post_id: other_post_id)
        nil
      end

      sig { params(tags: String).returns(T.untyped) }
      def count(tags)
        client.posts_count(tags: tags)
      end

      sig { params(id: Integer, options: T.untyped).returns(T.untyped) }
      def delete(id, **options)
        client.staff_post_posts_delete(id, **options)
      end

      sig { params(id: Integer, reason: String).returns(T.untyped) }
      def expunge(id, reason)
        client.staff_post_posts_expunge(id, reason: reason)
      end

      sig { params(id: Integer, options: T.untyped).returns(T::Array[Models::MinimalUser]) }
      def favorites(id, **options)
        wrap(Models::MinimalUser, client.post_favorites_index(id, **options))
      end

      sig { params(id: Integer, v1: T.nilable(T::Boolean), mode: T.nilable(String)).returns(T.nilable(Models::PostActions)) }
      def get(id, v1: nil, mode: nil)
        v1, mode = post_format(v1, mode)
        nil_on_not_found { post_from(client.posts_show(id, v1: v1, mode: mode), v1, mode) }
      end

      sig { params(id: Integer, v1: T.nilable(T::Boolean), mode: T.nilable(String), options: T.untyped).returns(Models::PostActions) }
      def mark_translated(id, v1: nil, mode: nil, **options)
        v1, mode = post_format(v1, mode)
        post_from(client.posts_mark_as_translated(id, post: options, v1: v1, mode: mode), v1, mode)
      end

      sig { params(id: Integer, options: T.untyped).returns(String) }
      def move_favorites(id, **options)
        T.unsafe(client).staff_post_posts_move_favorites(id, **options)
      end

      sig { params(id: Integer).returns(T::Array[T.untyped]) }
      def previous_owners(id)
        client.staff_post_posts_previous_owners(id)
      end

      sig { params(v1: T.nilable(T::Boolean), mode: T.nilable(String), options: T.untyped).returns(Models::PostActions) }
      def random(v1: nil, mode: nil, **options)
        v1, mode = post_format(v1, mode)
        post_from(client.posts_random(**options, v1: v1, mode: mode), v1, mode)
      end

      # A hash of model_version, post_data (ThumbnailPosts), post_id, and results.
      sig { params(id: Integer, options: T.untyped).returns(T::Hash[Symbol, T.untyped]) }
      def recommended_by_artist(id, **options)
        data = client.post_recommendations_artist(id, **options)
        data.merge(post_data: wrap(Models::ThumbnailPost, data[:post_data]))
      end

      # A hash of model_version, post_data (ThumbnailPosts), post_id, and results.
      sig { params(id: Integer, options: T.untyped).returns(T::Hash[Symbol, T.untyped]) }
      def recommended_by_tags(id, **options)
        data = client.post_recommendations_tags(id, **options)
        data.merge(post_data: wrap(Models::ThumbnailPost, data[:post_data]))
      end

      sig { params(id: Integer).returns(Models::Post) }
      def regenerate_thumbnails(id)
        Models::Post.new(e621, client.staff_post_posts_regenerate_thumbnails(id)[:post])
      end

      sig { params(id: Integer).returns(NilClass) }
      def regenerate_videos(id)
        client.staff_post_posts_regenerate_videos(id)
        nil
      end

      # nil if the post already belonged to the new owner.
      sig { params(id: Integer, options: T.untyped).returns(T.nilable(T::Hash[Symbol, T.untyped])) }
      def reown(id, **options)
        client.staff_post_posts_reowner(id, reowner: options)
      end

      sig { params(id: Integer, version_id: Integer).returns(NilClass) }
      def revert(id, version_id)
        client.posts_revert(id, version_id: version_id)
        nil
      end

      # A single post when md5 is given, otherwise an array.
      sig { params(v1: T.nilable(T::Boolean), mode: T.nilable(String), options: T.untyped).returns(T.any(Models::PostActions, T::Array[Models::PostActions])) }
      def search(v1: nil, mode: nil, **options)
        v1, mode = post_format(v1, mode)
        data = client.posts_index(**options, v1: v1, mode: mode)
        return post_from(data, v1, mode) if options[:md5]
        (v1 ? data[:posts] : data).map { |post| wrap_post(post, v1, mode) }
      end

      # seq is "next" or "prev".
      sig { params(id: Integer, v1: T.nilable(T::Boolean), mode: T.nilable(String), options: T.untyped).returns(Models::PostActions) }
      def sequence(id, v1: nil, mode: nil, **options)
        v1, mode = post_format(v1, mode)
        post_from(client.posts_show_seq(id, **options, v1: v1, mode: mode), v1, mode)
      end

      sig { params(id: Integer).returns(T.untyped) }
      def undelete(id)
        client.staff_post_posts_undelete(id)
      end

      sig { params(id: Integer, v1: T.nilable(T::Boolean), mode: T.nilable(String), options: T.untyped).returns(Models::PostActions) }
      def update(id, v1: nil, mode: nil, **options)
        v1, mode = post_format(v1, mode)
        post_from(client.posts_update(id, post: options, v1: v1, mode: mode), v1, mode)
      end

      sig { params(id: Integer, v1: T.nilable(T::Boolean), mode: T.nilable(String)).returns(Models::PostActions) }
      def update_iqdb(id, v1: nil, mode: nil)
        v1, mode = post_format(v1, mode)
        post_from(client.posts_update_iqdb(id, v1: v1, mode: mode), v1, mode)
      end

      private

      # v1 responses wrap the post in { post: }
      sig { params(data: T::Hash[Symbol, T.untyped], v1: T.nilable(T::Boolean), mode: T.nilable(String)).returns(Models::PostActions) }
      def post_from(data, v1, mode)
        T.cast(wrap_post(v1 ? data[:post] : data, v1, mode), Models::PostActions)
      end
    end
  end
end
