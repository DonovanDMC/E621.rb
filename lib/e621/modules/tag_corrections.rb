# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class TagCorrections < Base
      sig { params(id: Integer).returns(String) }
      def correct(id)
        client.tag_corrections_create(id, commit: "Fix")
      end

      sig { params(id: Integer).returns(Models::TagCorrection) }
      def get(id)
        wrap(Models::TagCorrection, client.tag_corrections_show(id))
      end
    end
  end
end
