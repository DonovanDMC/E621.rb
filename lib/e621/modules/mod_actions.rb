# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class ModActions < Base
      sig { params(id: Integer).returns(T.nilable(Models::ModAction)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::ModAction, client.mod_actions_show(id))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::ModAction]) }
      def search(**options)
        wrap(Models::ModAction, client.mod_actions_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
