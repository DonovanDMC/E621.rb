# frozen_string_literal: true
# typed: strict

require("json")

class E621
  module Models
    # Attributes are read from the response, and typed in rbi/e621/attributes.rbi from the model's schema.
    class Base
      extend(T::Sig)

      class << self
        extend(T::Sig)

        # the e621_openapi schema the model's attributes come from
        sig { params(name: T.nilable(String)).returns(T.nilable(String)) }
        def schema(name = nil)
          @schema = T.let(name, T.nilable(String)) if name
          parent = superclass
          @schema || (parent && parent < Base ? T.unsafe(parent).schema : nil)
        end
      end

      sig { returns(E621) }
      attr_reader(:e621)

      sig { returns(T::Hash[Symbol, T.untyped]) }
      attr_reader(:data)

      sig { params(e621: E621, data: T::Hash[Symbol, T.untyped]).void }
      def initialize(e621, data)
        @e621 = e621
        @data = data
      end

      sig { params(key: T.any(Symbol, String)).returns(T.untyped) }
      def [](key)
        data[key.to_sym]
      end

      sig { params(key: T.any(Symbol, String)).returns(T::Boolean) }
      def key?(key)
        data.key?(key.to_sym)
      end

      sig { returns(T::Hash[Symbol, T.untyped]) }
      def to_h
        data
      end

      sig { params(args: T.untyped).returns(String) }
      def to_json(*args)
        T.unsafe(data).to_json(*args)
      end

      sig { params(other: T.untyped).returns(T::Boolean) }
      def ==(other)
        return false unless other.is_a?(Base) && other.instance_of?(self.class)
        other.data == data
      end
      alias eql? ==

      sig { returns(Integer) }
      def hash
        [self.class, data].hash
      end

      sig { returns(String) }
      def inspect
        "#<#{self.class} #{data.map { |key, value| "#{key}=#{value.inspect}" }.join(' ')}>"
      end

      private

      sig { params(name: Symbol, args: T.untyped, block: T.untyped).returns(T.untyped) }
      def method_missing(name, *args, &block)
        return data[name] if args.empty? && block.nil? && data.key?(name)
        super
      end

      sig { params(name: Symbol, include_private: T::Boolean).returns(T::Boolean) }
      def respond_to_missing?(name, include_private = false)
        return true if data.key?(name)
        super ? true : false
      end
    end
  end
end
