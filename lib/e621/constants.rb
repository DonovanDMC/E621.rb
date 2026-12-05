# frozen_string_literal: true
# typed: strict

require("sorbet-runtime")
require_relative("version")

class E621
  module Constants
    DEFAULT_BASE_URL = "https://e621.net"
    USER_AGENT = T.let("E621.rb/#{VERSION} (#{WEBSITE})".freeze, String)
  end
end
