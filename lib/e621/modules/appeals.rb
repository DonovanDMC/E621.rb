# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Appeals < Base
      sig { params(id: Integer).returns(Models::Appeal) }
      def claim(id)
        wrap(Models::Appeal, client.appeals_claim(id))
      end

      sig { params(id: Integer).returns(T.nilable(Models::Appeal)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::Appeal, client.appeals_show(id))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Appeal]) }
      def search(**options)
        wrap(Models::Appeal, client.appeals_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(Models::Appeal) }
      def unclaim(id)
        wrap(Models::Appeal, client.appeals_unclaim(id))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.appeals_update(id, appeal: options)
        nil
      end
    end
  end
end
