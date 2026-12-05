# frozen_string_literal: true

require_relative("test_helper")

class PostFormatTest < Minitest::Test
  include(TestHelper)

  def test_basic_by_default
    stub_request(:get, "#{BASE}/posts/1.json").to_return(json(basic_post))
    assert_instance_of(E621::Models::BasicPost, E621.new.posts.get(1))
  end

  def test_default_reaches_the_request_and_model
    stub_request(:get, "#{BASE}/posts/1.json?mode=extended").to_return(json(basic_post))
    assert_instance_of(E621::Models::ExtendedPost, E621.new(default_post_format: { mode: "extended" }).posts.get(1))
  end

  def test_per_call_overrides_default
    stub_request(:get, "#{BASE}/posts/1.json?mode=thumbnail").to_return(json(basic_post))
    assert_instance_of(E621::Models::ThumbnailPost, E621.new(default_post_format: { mode: "extended" }).posts.get(1, mode: "thumbnail"))
  end

  def test_v1_default
    stub_request(:get, "#{BASE}/posts/1.json?v1=true").to_return(json({ post: basic_post }))
    stub_request(:get, "#{BASE}/posts.json?v1=true").to_return(json({ posts: [basic_post, basic_post(2)] }))
    e621 = E621.new(default_post_format: { v1: true })
    assert_instance_of(E621::Models::Post, e621.posts.get(1))
    assert_equal([1, 2], e621.posts.search.map(&:id))
  end

  def test_md5_search_returns_one_post
    stub_request(:get, "#{BASE}/posts.json?md5=abc").to_return(json(basic_post))
    assert_instance_of(E621::Models::BasicPost, E621.new.posts.search(md5: "abc"))
  end

  def test_model_methods_use_the_default
    stub_request(:get, "#{BASE}/posts/1.json?mode=extended").to_return(json(basic_post))
    stub_request(:patch, "#{BASE}/posts/1.json?mode=extended").with(body: { "post" => { "tag_string_diff" => "fox" } }).to_return(json(basic_post))
    post = E621.new(default_post_format: { mode: "extended" }).posts.get(1)
    assert_instance_of(E621::Models::ExtendedPost, post&.update(tag_string_diff: "fox"))
  end

  def test_favorites_and_popular_use_the_default
    stub_request(:get, "#{BASE}/favorites.json?mode=thumbnail").to_return(json([basic_post]))
    stub_request(:get, "#{BASE}/popular.json?mode=thumbnail").to_return(json([basic_post]))
    e621 = E621.new(default_post_format: { mode: "thumbnail" })
    assert_instance_of(E621::Models::ThumbnailPost, e621.favorites.search.first)
    assert_instance_of(E621::Models::ThumbnailPost, e621.popular.get.first)
  end
end
