# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Favorites < Base
      sig { params(post_id: Integer).returns(T.untyped) }
      def create(post_id)
        client.favorites_create(post_id: post_id)
      end

      sig { params(id: Integer).returns(T.untyped) }
      def delete(id)
        client.favorites_destroy(id)
      end

      sig { params(v1: T.nilable(T::Boolean), mode: T.nilable(String), options: T.untyped).returns(T::Array[Models::PostActions]) }
      def search(v1: nil, mode: nil, **options)
        v1, mode = post_format(v1, mode)
        data = client.favorites_index(**options, v1: v1, mode: mode)
        (v1 ? data[:posts] : data).map { |post| wrap_post(post, v1, mode) }
      end
    end
  end
end
