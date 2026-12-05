# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class PostActions < Base
      sig { returns(Integer) }
      def id
        data.fetch(:id)
      end

      sig { returns(String) }
      def ai_check
        e621.posts.ai_check(id)
      end

      sig { returns(NilClass) }
      def approve
        e621.post_approvals.create(id)
      end

      sig { params(other_post_id: Integer).returns(NilClass) }
      def copy_notes(other_post_id)
        e621.posts.copy_notes(id, other_post_id)
      end

      sig { params(score: T.untyped, no_unvote: T.nilable(T::Boolean)).returns(T.untyped) }
      def create_vote(score, no_unvote = nil)
        e621.post_votes.create(id, score, no_unvote)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def delete(**options)
        e621.posts.delete(id, **options)
      end

      sig { params(options: T.untyped).returns(Models::PostDisapproval) }
      def disapprove(**options)
        e621.post_disapprovals.create(**options, post_id: id)
      end

      sig { params(reason: String).returns(T.untyped) }
      def expunge(reason)
        e621.posts.expunge(id, reason)
      end

      sig { returns(T.untyped) }
      def favorite
        e621.favorites.create(id)
      end

      sig { params(options: T.untyped).returns(T::Array[Models::MinimalUser]) }
      def favorites(**options)
        e621.posts.favorites(id, **options)
      end

      sig { params(options: T.untyped).returns(Models::PostFlag) }
      def flag(**options)
        e621.post_flags.create(**options, post_id: id)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def mark_translated(**options)
        e621.posts.mark_translated(id, **options)
      end

      sig { params(options: T.untyped).returns(String) }
      def move_favorites(**options)
        e621.posts.move_favorites(id, **options)
      end

      sig { returns(T::Array[T.untyped]) }
      def previous_owners
        e621.posts.previous_owners(id)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def recommended_by_artist(**options)
        e621.posts.recommended_by_artist(id, **options)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def recommended_by_tags(**options)
        e621.posts.recommended_by_tags(id, **options)
      end

      sig { returns(Models::Post) }
      def regenerate_thumbnails
        e621.posts.regenerate_thumbnails(id)
      end

      sig { returns(NilClass) }
      def regenerate_videos
        e621.posts.regenerate_videos(id)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def reown(**options)
        e621.posts.reown(id, **options)
      end

      sig { params(version_id: Integer).returns(NilClass) }
      def revert(version_id)
        e621.posts.revert(id, version_id)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def sequence(**options)
        e621.posts.sequence(id, **options)
      end

      sig { returns(NilClass) }
      def unapprove
        e621.post_approvals.delete(id)
      end

      sig { returns(T.untyped) }
      def undelete
        e621.posts.undelete(id)
      end

      sig { returns(T.untyped) }
      def unfavorite
        e621.favorites.delete(id)
      end

      sig { returns(NilClass) }
      def unvote
        e621.post_votes.unvote(id)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def update(**options)
        e621.posts.update(id, **options)
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def update_iqdb(**options)
        e621.posts.update_iqdb(id, **options)
      end
    end
  end
end
