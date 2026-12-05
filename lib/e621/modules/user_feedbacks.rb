# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class UserFeedbacks < Base
      sig { params(options: T.untyped).returns(Models::UserFeedback) }
      def create(**options)
        wrap(Models::UserFeedback, client.user_feedbacks_create(user_feedback: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.user_feedbacks_delete(id)
        nil
      end

      sig { params(id: Integer).returns(NilClass) }
      def destroy(id)
        client.user_feedbacks_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::UserFeedback)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::UserFeedback, client.user_feedbacks_show(id))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::UserFeedback]) }
      def search(**options)
        wrap(Models::UserFeedback, client.user_feedbacks_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(NilClass) }
      def undelete(id)
        client.user_feedbacks_undelete(id)
        nil
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.user_feedbacks_update(id, user_feedback: options)
        nil
      end
    end
  end
end
