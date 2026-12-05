# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Base
      extend(T::Sig)
      extend(T::Helpers)

      abstract!

      sig { returns(E621) }
      attr_reader(:e621)

      sig { params(e621: E621).void }
      def initialize(e621)
        @e621 = e621
      end

      sig { returns(String) }
      def inspect
        "#<#{self.class}>"
      end

      private

      sig { returns(Client) }
      def client
        e621.client
      end

      sig { params(klass: T.class_of(Models::Base), data: T.untyped).returns(T.untyped) }
      def wrap(klass, data)
        data.is_a?(Array) ? data.map { |item| klass.new(e621, item) } : klass.new(e621, data)
      end

      sig { type_parameters(:R).params(block: T.proc.returns(T.type_parameter(:R))).returns(T.nilable(T.type_parameter(:R))) }
      def nil_on_not_found(&block)
        yield
      rescue E621OpenAPI::Error => e
        raise unless e.status == 404
        nil
      end

      # { name: "x", limit: 5 }, :search, %i[limit page] => { limit: 5, search: { name: "x" } }
      sig { params(options: T::Hash[Symbol, T.untyped], root: Symbol, exclude: T::Array[Symbol]).returns(T::Hash[Symbol, T.untyped]) }
      def prefix(options, root, exclude = [])
        result, rest = options.partition { |key, _| exclude.include?(key) }.map(&:to_h)
        result = T.must(result)
        rest = T.must(rest)
        result[root] = rest unless rest.empty?
        result
      end

      # the default post format fills in whatever wasn't given
      sig { params(v1: T.nilable(T::Boolean), mode: T.nilable(String)).returns([T.nilable(T::Boolean), T.nilable(String)]) }
      def post_format(v1, mode)
        default = e621.options.default_post_format
        [v1.nil? ? default.v1 : v1, mode || default.mode]
      end

      sig { params(data: T.untyped, v1: T.nilable(T::Boolean), mode: T.nilable(String)).returns(Models::Base) }
      def wrap_post(data, v1, mode)
        return Models::Post.new(e621, data) if v1
        case mode
        when "extended" then Models::ExtendedPost.new(e621, data)
        when "thumbnail" then Models::ThumbnailPost.new(e621, data)
        else Models::BasicPost.new(e621, data)
        end
      end
    end
  end
end
