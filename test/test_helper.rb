# frozen_string_literal: true

require("minitest/autorun")
require("webmock/minitest")
require("e621")

module TestHelper
  BASE = "https://e621.net"

  def json(body, status: 200, headers: {})
    { status: status, body: JSON.generate(body), headers: { "Content-Type" => "application/json" }.merge(headers) }
  end

  # records the delays instead of sleeping
  def no_sleep(e621)
    delays = []
    e621.client.define_singleton_method(:sleep) { |delay| delays << delay }
    delays
  end

  def basic_post(id = 1) = { id: id, file: {}, tags: {} }
end
