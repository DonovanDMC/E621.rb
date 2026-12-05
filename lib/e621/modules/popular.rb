# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Popular < Base
      sig { params(v1: T.nilable(T::Boolean), mode: T.nilable(String), options: T.untyped).returns(T::Array[Models::PostActions]) }
      def get(v1: nil, mode: nil, **options)
        v1, mode = post_format(v1, mode)
        data = client.popular_index(**options, v1: v1, mode: mode)
        (v1 ? data[:posts] : data).map { |post| wrap_post(post, v1, mode) }
      end
    end
  end
end
