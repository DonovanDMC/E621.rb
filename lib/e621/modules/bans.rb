# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Bans < Base
      sig { params(id: Integer).returns(T.nilable(Models::Ban)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::Ban, client.bans_show(id))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Ban]) }
      def search(**options)
        wrap(Models::Ban, client.bans_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
