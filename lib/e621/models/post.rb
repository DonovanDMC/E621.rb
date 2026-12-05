# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Post < PostActions
      schema("LegacyPost")
    end
  end
end
