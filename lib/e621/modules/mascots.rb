# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Mascots < Base
      sig { params(options: T.untyped).returns(Models::Mascot) }
      def create(**options)
        wrap(Models::Mascot, client.mascots_create(mascot: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.mascots_destroy(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Mascot]) }
      def search(**options)
        wrap(Models::Mascot, client.mascots_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.mascots_update(id, mascot: options)
        nil
      end
    end
  end
end
