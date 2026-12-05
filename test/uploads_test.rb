# frozen_string_literal: true

require_relative("test_helper")

class UploadsTest < Minitest::Test
  include(TestHelper)

  def setup
    @e621 = E621.new
    @e621.uploads.define_singleton_method(:sleep) { |_| nil }
  end

  def test_returns_the_post_when_finished_inline
    stub_request(:post, "#{BASE}/uploads.json").to_return(json({ success: true, post_id: 5 }))
    stub_request(:get, "#{BASE}/posts/5.json").to_return(json(basic_post(5)))
    assert_equal(5, @e621.uploads.create(file: StringIO.new("img"), tag_string: "fox", rating: "s").id)
    assert_requested(:post, "#{BASE}/uploads.json") { it.body.include?("name=\"upload[tag_string]\"") }
  end

  def test_waits_for_processing
    stub_request(:post, "#{BASE}/uploads.json").to_return(json({ success: true, upload_id: 9 }))
    stub_request(:get, "#{BASE}/uploads/9.json").to_return(json({ id: 9, status: "processing", post_id: nil }), json({ id: 9, status: "completed", post_id: 5 }))
    stub_request(:get, "#{BASE}/posts/5.json").to_return(json(basic_post(5)))
    assert_equal(5, @e621.uploads.create(direct_url: "https://example.com/a.png").id)
    assert_requested(:get, "#{BASE}/uploads/9.json", times: 2)
  end

  def test_failed_upload
    stub_request(:get, "#{BASE}/uploads/9.json").to_return(json({ id: 9, status: "failed", error_message: "bad file" }))
    error = assert_raises(E621::Error) { @e621.uploads.wait(9) }
    assert_includes(error.message, "bad file")
  end

  def test_duplicate_upload
    stub_request(:get, "#{BASE}/uploads/9.json").to_return(json({ id: 9, status: "duplicate: 3", duplicate_post_id: 3 }))
    assert_raises(E621::Error) { @e621.uploads.wait(9) }
  end

  def test_gives_up_after_the_timeout
    stub_request(:get, "#{BASE}/uploads/9.json").to_return(json({ id: 9, status: "processing" }))
    assert_raises(E621::Error) { @e621.uploads.wait(9, interval: 1, timeout: 0) }
  end
end
