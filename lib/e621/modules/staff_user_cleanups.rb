# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class StaffUserCleanups < Base
      sig { params(id: Integer).returns(String) }
      def clear_avatar(id)
        client.staff_user_cleanups_clear_avatar(id)
      end

      sig { params(id: Integer).returns(String) }
      def clear_profile(id)
        client.staff_user_cleanups_clear_profile(id)
      end

      sig { params(id: Integer).returns(String) }
      def hide_blips(id)
        client.staff_user_cleanups_hide_blips(id)
      end

      sig { params(id: Integer).returns(String) }
      def hide_comments(id)
        client.staff_user_cleanups_hide_comments(id)
      end

      sig { params(id: Integer).returns(String) }
      def hide_forum_posts(id)
        client.staff_user_cleanups_hide_forum_posts(id)
      end
    end
  end
end
