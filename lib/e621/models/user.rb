# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class User < Base
      schema("User")

      sig { params(options: T.untyped).returns(String) }
      def admin_edit(**options)
        e621.staff_users.update(id, **options)
      end

      sig { returns(T.untyped) }
      def clear_favorites
        e621.users.clear_favorites(id)
      end

      sig { returns(T.untyped) }
      def fix_counts
        e621.users.fix_counts
      end

      sig { returns(T.untyped) }
      def staff_fix_counts
        e621.users.staff_fix_counts(id)
      end

      sig { returns(T.any(FullUser, FullCurrentUser)) }
      def upload_limit
        e621.users.upload_limit(id) || raise(Error, "Got nil upload_limit for user #{id}")
      end
    end
  end
end
