# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class UserFeedback < Base
      schema("UserFeedback")

      sig { returns(NilClass) }
      def delete
        e621.user_feedbacks.delete(id)
      end

      sig { returns(NilClass) }
      def destroy
        e621.user_feedbacks.destroy(id)
      end

      sig { returns(NilClass) }
      def undelete
        e621.user_feedbacks.undelete(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.user_feedbacks.update(id, **options)
      end
    end
  end
end
