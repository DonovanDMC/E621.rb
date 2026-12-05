# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class DText < Base
      sig { params(body: String, allow_color: T.nilable(T::Boolean)).returns(T.untyped) }
      def preview(body, allow_color = nil)
        client.dtext_previews_create(body: body, allow_color: allow_color)
      end
    end
  end
end
