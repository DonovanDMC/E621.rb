# frozen_string_literal: true

require_relative("test_helper")

class ClientTest < Minitest::Test
  include(TestHelper)

  def test_loads_everything
    Zeitwerk::Loader.eager_load_all
  end

  def test_every_module_is_attached
    e621 = E621.new
    modules = E621::Modules.constants.map { E621::Modules.const_get(it) }.select { it.is_a?(Class) && it < E621::Modules::Base }
    attached = e621.instance_variables.map { e621.instance_variable_get(it).class }
    assert_empty(modules - attached)
  end

  def test_default_user_agent
    stub_request(:get, "#{BASE}/posts/1.json").with(headers: { "User-Agent" => E621::Constants::USER_AGENT }).to_return(json(basic_post))
    E621.new.posts.get(1)
  end

  def test_user_agent_includes_auth_user
    assert_includes(E621.new(auth_user: "fox", auth_key: "key").client.user_agent, "\"fox\"")
  end

  def test_basic_auth
    stub_request(:get, "#{BASE}/posts/1.json").with(basic_auth: %w[fox key]).to_return(json(basic_post))
    E621.new(auth_user: "fox", auth_key: "key").posts.get(1)
  end

  def test_search_options_are_nested
    stub_request(:get, "#{BASE}/artists.json?limit=5&search[name]=fox").to_return(json([{ id: 1, name: "fox" }]))
    artists = E621.new.artists.search(name: "fox", limit: 5)
    assert_instance_of(E621::Models::Artist, artists.first)
    assert_equal("fox", artists.first.name)
  end

  def test_body_options_are_nested
    stub_request(:post, "#{BASE}/artists.json").with(body: { "artist" => { "name" => "fox" } }).to_return(json({ id: 1, name: "fox" }, status: 201))
    assert_equal(1, E621.new.artists.create(name: "fox").id)
  end

  def test_not_found_returns_nil
    stub_request(:get, "#{BASE}/artists/fox.json").to_return(json({ success: false }, status: 404))
    assert_nil(E621.new.artists.get("fox"))
  end

  def test_unexpected_response_raises
    stub_request(:get, "#{BASE}/posts.json").to_return(json({ success: false, message: "bad" }, status: 422))
    error = assert_raises(E621::UnexpectedResponseError) { E621.new.posts.search }
    assert_equal(422, error.status)
    assert_includes(error.message, "bad")
    assert_kind_of(E621OpenAPI::Error, error)
  end

  def test_validation_errors_are_in_the_message
    stub_request(:post, "#{BASE}/artists.json").to_return(json({ errors: { name: ["has already been taken"] } }, status: 422))
    error = assert_raises(E621::UnexpectedResponseError) { E621.new.artists.create(name: "fox") }
    assert_includes(error.message, "name: has already been taken")
  end

  def test_redirects_return_the_location
    stub_request(:post, "#{BASE}/staff/stuck_dnp.json").to_return(status: 302, headers: { "Location" => "#{BASE}/posts" })
    assert_equal("#{BASE}/posts", E621.new.staff_stuck_dnp.create("fox"))
  end

  def test_no_content_returns_nil
    stub_request(:delete, "#{BASE}/artists/1.json").to_return(status: 204)
    assert_nil(E621.new.artists.delete(1))
  end

  def test_model_convenience_methods
    stub_request(:get, "#{BASE}/artists/1.json").to_return(json({ id: 1, name: "fox" }))
    stub_request(:put, "#{BASE}/artists/1/revert.json?version_id=2").to_return(status: 204)
    stub_request(:patch, "#{BASE}/artists/1.json").to_return(status: 204)
    artist = E621.new.artists.get(1)
    assert_nil(artist&.revert(2))
    assert_nil(artist&.update(name: "fox"))
  end

  def test_model_data
    artist = E621::Models::Artist.new(E621.new, { id: 1, name: "fox" })
    assert_equal("fox", artist[:name])
    assert_equal("fox", artist["name"])
    assert_respond_to(artist, :name)
    refute_respond_to(artist, :nope)
    assert_raises(NoMethodError) { artist.nope }
    assert_equal({ id: 1, name: "fox" }, artist.to_h)
    assert_equal('{"id":1,"name":"fox"}', artist.to_json)
    assert_equal(artist, E621::Models::Artist.new(E621.new, { id: 1, name: "fox" }))
  end

  def test_users_get_picks_the_model
    stub_request(:get, "#{BASE}/users/1.json").to_return(json({ id: 1, blacklisted_tags: "" }))
    stub_request(:get, "#{BASE}/users/2.json").to_return(json({ id: 2 }))
    e621 = E621.new
    assert_instance_of(E621::Models::FullCurrentUser, e621.users.get(1))
    assert_instance_of(E621::Models::FullUser, e621.users.get(2))
  end

  def test_staff_vote_trends_pairs
    stub_request(:get, "#{BASE}/staff/vote_trends.json?user=1").to_return(json([{ id: 1 }, [1, 2], { id: 2 }, [3]]))
    assert_equal([{ trend: { id: 1 }, scores: [1, 2] }, { trend: { id: 2 }, scores: [3] }], E621.new.staff_vote_trends.get(user: 1))
  end

  def test_tag_subscriptions_create
    stub_request(:post, "#{BASE}/tag_subscriptions.json").with(body: { "tag_names" => "fox wolf" }).to_return(json({ added: [{ id: 1 }], errors: [] }))
    result = E621.new.tag_subscriptions.create(%w[fox wolf])
    assert_instance_of(E621::Models::TagSubscription, result[:added].first)
  end

  def test_mod_action_is
    action = E621::Models::ModAction.new(E621.new, { id: 1, action: "artist_delete", values: { artist_id: 1 } })
    assert(action.is?(:artist_delete))
    refute(action.is?("pool_delete"))
  end

  def test_logger
    stub_request(:get, "#{BASE}/posts/1.json").to_return(json(basic_post))
    io = StringIO.new
    E621.new(logger: Logger.new(io)).posts.get(1)
    assert_includes(io.string, "-> GET #{BASE}/posts/1.json")
    assert_includes(io.string, "<- GET #{BASE}/posts/1.json 200")
  end

  def test_timeouts_are_passed_through
    stub_request(:get, "#{BASE}/posts/1.json").to_timeout
    assert_raises(Net::OpenTimeout) { E621.new(request_timeout: 1).posts.get(1) }
    assert_equal(1, E621.new(request_timeout: 1).client.instance_variable_get(:@read_timeout))
  end
end
