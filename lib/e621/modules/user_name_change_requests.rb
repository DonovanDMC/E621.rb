# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class UserNameChangeRequests < Base
      sig { params(authenticity_token: String, options: T.untyped).returns(String) }
      def create(authenticity_token:, **options)
        client.user_name_change_requests_create(authenticity_token: authenticity_token, user_name_change_request: options)
      end

      sig { params(id: Integer).returns(String) }
      def delete(id)
        client.user_name_change_requests_destroy(id)
      end

      sig { params(id: Integer).returns(T.nilable(Models::UserNameChangeRequest)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::UserNameChangeRequest, client.user_name_change_requests_show(id))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::UserNameChangeRequest]) }
      def search(**options)
        wrap(Models::UserNameChangeRequest, client.user_name_change_requests_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
