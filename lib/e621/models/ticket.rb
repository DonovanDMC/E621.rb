# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Ticket < Base
      schema("Ticket")

      sig { returns(Models::Ticket) }
      def claim
        e621.tickets.claim(id)
      end

      sig { returns(Models::Ticket) }
      def unclaim
        e621.tickets.unclaim(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.tickets.update(id, **options)
      end
    end
  end
end
