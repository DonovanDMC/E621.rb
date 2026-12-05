# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class IqdbQueries < Base
      # Each result is a hash of hash, post, post_id, and score. post is an IQDBPost with v1, otherwise a BasicPost.
      sig { params(v1: T.nilable(T::Boolean), options: T.untyped).returns(T::Array[T::Hash[Symbol, T.untyped]]) }
      def get(v1: nil, **options)
        v1 = post_format(v1, nil).first
        wrap_results(client.iqdb_queries_show(search: options, v1: v1), v1)
      end

      # Like get, but sent as a POST, so a file can be given.
      sig { params(v1: T.nilable(T::Boolean), options: T.untyped).returns(T::Array[T::Hash[Symbol, T.untyped]]) }
      def post(v1: nil, **options)
        v1 = post_format(v1, nil).first
        wrap_results(client.iqdb_queries_show_post(search: options, v1: v1), v1)
      end

      private

      sig { params(data: T::Array[T::Hash[Symbol, T.untyped]], v1: T.nilable(T::Boolean)).returns(T::Array[T::Hash[Symbol, T.untyped]]) }
      def wrap_results(data, v1)
        data.map do |result|
          post = v1 ? Models::IQDBPost.new(e621, result.dig(:post, :posts)) : Models::BasicPost.new(e621, result[:post])
          result.merge(post: post)
        end
      end
    end
  end
end
