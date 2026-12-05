# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Users < Base
      sig { returns(T.untyped) }
      def avatar_menu
        client.users_avatar_menu
      end

      sig { params(id_or_name: T.any(String, Integer)).returns(String) }
      def clear_favorites(id_or_name)
        client.users_flush_favorites(id_or_name)
      end

      sig { returns(String) }
      def fix_counts
        client.maintenance_user_count_fixes_create
      end

      # A FullCurrentUser for the authenticated user, otherwise a FullUser.
      sig { params(id_or_name: T.any(String, Integer)).returns(T.nilable(T.any(Models::FullUser, Models::FullCurrentUser))) }
      def get(id_or_name)
        nil_on_not_found { wrap_full(client.users_show(id_or_name)) }
      end

      sig { returns(Models::FullCurrentUser) }
      def me
        wrap(Models::FullCurrentUser, client.users_me)
      end

      sig { params(options: T.untyped).returns(T::Array[T.any(Models::CurrentUser, Models::User)]) }
      def search(**options)
        client.users_index(**prefix(options, :search, %i[limit page])).map do |user|
          user.key?(:blacklisted_tags) ? Models::CurrentUser.new(e621, user) : Models::User.new(e621, user)
        end
      end

      sig { params(id_or_name: T.any(String, Integer)).returns(String) }
      def staff_fix_counts(id_or_name)
        client.users_fix_counts(id_or_name)
      end

      sig { params(id_or_name: T.any(String, Integer), options: T.untyped).returns(NilClass) }
      def update(id_or_name, **options)
        client.users_update(id_or_name, user: options)
        nil
      end

      sig { params(options: T.untyped).returns(String) }
      def update_avatar_crop(**options)
        T.unsafe(client).maintenance_user_avatars_update(**options)
      end

      sig { params(dmail_id: Integer, words: String).returns(NilClass) }
      def update_dmail_filter(dmail_id, words)
        client.maintenance_user_dmail_filters_update(dmail_id: dmail_id, dmail_filter: { words: words })
        nil
      end

      sig { params(id_or_name: T.any(String, Integer)).returns(T.nilable(T.any(Models::FullUser, Models::FullCurrentUser))) }
      def upload_limit(id_or_name)
        nil_on_not_found { wrap_full(client.users_upload_limit(id_or_name)) }
      end

      sig { returns(T.untyped) }
      def upload_tags
        client.users_upload_tags
      end

      private

      sig { params(data: T::Hash[Symbol, T.untyped]).returns(T.any(Models::FullUser, Models::FullCurrentUser)) }
      def wrap_full(data)
        data.key?(:blacklisted_tags) ? Models::FullCurrentUser.new(e621, data) : Models::FullUser.new(e621, data)
      end
    end
  end
end
