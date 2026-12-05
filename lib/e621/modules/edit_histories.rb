# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class EditHistories < Base
      sig { params(id: Integer, type: T.untyped).returns(T.nilable(T::Array[Models::EditHistory])) }
      def get(id, type)
        nil_on_not_found do
          wrap(Models::EditHistory, client.edit_histories_show(id, type: type))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::EditHistory]) }
      def search(**options)
        wrap(Models::EditHistory, client.edit_histories_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
