# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class ModAction < Base
      schema("ModAction")

      sig { params(action: T.any(String, Symbol)).returns(T::Boolean) }
      def is?(action)
        self.action == action.to_s
      end
    end
  end
end
