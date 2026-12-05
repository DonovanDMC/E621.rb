# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class DBExports < Base
      sig { returns(T::Array[Models::DBExport]) }
      def get
        wrap(Models::DBExport, client.db_exports_index)
      end
    end
  end
end
