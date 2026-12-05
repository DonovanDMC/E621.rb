# frozen_string_literal: true

require_relative("test_helper")

class RatelimitTest < Minitest::Test
  include(TestHelper)

  def ratelimited(retry_after = "2") = { status: 429, body: "", headers: retry_after ? { "Retry-After" => retry_after } : {} }

  def test_retries_and_returns_the_success
    stub_request(:get, "#{BASE}/posts/1.json").to_return(ratelimited, ratelimited, json(basic_post))
    e621 = E621.new
    delays = no_sleep(e621)
    assert_equal(1, e621.posts.get(1)&.id)
    assert_equal([2.0, 2.0], delays)
  end

  def test_on_ratelimit_info
    stub_request(:get, "#{BASE}/posts/1.json").to_return(ratelimited, json(basic_post))
    infos = []
    e621 = E621.new(ratelimit: { on_ratelimit: ->(info) { infos << info } })
    no_sleep(e621)
    e621.posts.get(1)
    assert_equal(1, infos.size)
    assert_equal(1, infos.first.attempt)
    assert_equal(3, infos.first.max_retries)
    assert_equal(2.0, infos.first.retry_after)
    assert(infos.first.will_retry)
  end

  def test_raises_once_retries_are_exhausted
    stub_request(:get, "#{BASE}/posts/1.json").to_return(ratelimited)
    infos = []
    e621 = E621.new(ratelimit: { max_retries: 2, on_ratelimit: ->(info) { infos << info } })
    no_sleep(e621)
    error = assert_raises(E621::RatelimitError) { e621.posts.get(1) }
    assert_equal(2.0, error.retry_after)
    assert_equal(429, error.status)
    assert_equal([true, true, false], infos.map(&:will_retry))
    assert_requested(:get, "#{BASE}/posts/1.json", times: 3)
  end

  def test_no_retry_when_disabled
    stub_request(:get, "#{BASE}/posts/1.json").to_return(ratelimited)
    e621 = E621.new(ratelimit: { retry: false })
    assert_raises(E621::RatelimitError) { e621.posts.get(1) }
    assert_requested(:get, "#{BASE}/posts/1.json", times: 1)
  end

  def test_backs_off_without_retry_after
    stub_request(:get, "#{BASE}/posts/1.json").to_return(ratelimited(nil), ratelimited(nil), ratelimited(nil), json(basic_post))
    e621 = E621.new(ratelimit: { retry_delay: 1, max_retry_delay: 3 })
    delays = no_sleep(e621)
    e621.posts.get(1)
    assert_equal([1, 2, 3], delays)
  end

  def test_retries_resend_the_body
    stub_request(:post, "#{BASE}/artists.json").with(body: { "artist" => { "name" => "fox" } }).to_return(ratelimited, json({ id: 1 }, status: 201))
    e621 = E621.new
    no_sleep(e621)
    assert_equal(1, e621.artists.create(name: "fox").id)
    assert_requested(:post, "#{BASE}/artists.json", times: 2)
  end

  def response(retry_after)
    Net::HTTPTooManyRequests.new("1.1", "429", "Too Many Requests").tap { it["Retry-After"] = retry_after if retry_after }
  end

  def test_parse_retry_after
    assert_nil(E621::RatelimitError.parse_retry_after(response(nil)))
    assert_equal(5.0, E621::RatelimitError.parse_retry_after(response("5")))
    assert_in_delta(30, E621::RatelimitError.parse_retry_after(response((Time.now + 30).httpdate)), 2)
    assert_nil(E621::RatelimitError.parse_retry_after(response("soon")))
  end
end
