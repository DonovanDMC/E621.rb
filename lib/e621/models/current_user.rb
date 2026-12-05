# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class CurrentUser < User
      schema("CurrentUser")

      sig { returns(T.untyped) }
      def avatar_menu
        e621.users.avatar_menu
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.users.update(id, **options)
      end

      sig { params(options: T.untyped).returns(String) }
      def update_avatar_crop(**options)
        e621.users.update_avatar_crop(**options)
      end
    end
  end
end
