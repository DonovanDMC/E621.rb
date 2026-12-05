# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Tickets < Base
      sig { params(id: Integer).returns(Models::Ticket) }
      def claim(id)
        wrap(Models::Ticket, client.tickets_claim(id))
      end

      sig { params(id: Integer).returns(T.nilable(Models::Ticket)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::Ticket, client.tickets_show(id))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Ticket]) }
      def search(**options)
        wrap(Models::Ticket, client.tickets_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(Models::Ticket) }
      def unclaim(id)
        wrap(Models::Ticket, client.tickets_unclaim(id))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.tickets_update(id, ticket: options)
        nil
      end
    end
  end
end
