# frozen_string_literal: true
# typed: strict

class E621
  # The v1/mode a post-returning method falls back to when called without them.
  class PostFormat < T::Struct
    MODES = T.let(%w[basic extended thumbnail].freeze, T::Array[String])

    const(:v1, T.nilable(T::Boolean))
    const(:mode, T.nilable(String))
  end
end
