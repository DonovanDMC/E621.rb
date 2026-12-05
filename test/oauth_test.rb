# frozen_string_literal: true

require_relative("test_helper")

class OAuthTest < Minitest::Test
  include(TestHelper)

  def token(access = "access", created_at: Time.now.to_i, expires_in: 7200)
    { access_token: access, refresh_token: "refresh", token_type: "Bearer", expires_in: expires_in, created_at: created_at, scope: "openid" }
  end

  def test_static_bearer_token
    stub_request(:get, "#{BASE}/posts/1.json").with(headers: { "Authorization" => "Bearer abc" }).to_return(json(basic_post))
    E621.new(auth_token: "abc").posts.get(1)
  end

  def test_bearer_token_proc_wins_and_falls_back
    tokens = ["abc", nil]
    e621 = E621.new(auth_user: "fox", auth_key: "key", auth_token: -> { tokens.shift })
    stub_request(:get, "#{BASE}/posts/1.json").with(headers: { "Authorization" => "Bearer abc" }).to_return(json(basic_post))
    e621.posts.get(1)
    stub_request(:get, "#{BASE}/posts/1.json").with(basic_auth: %w[fox key]).to_return(json(basic_post))
    e621.posts.get(1)
  end

  def test_token_set_after_construction
    e621 = E621.new
    e621.options.auth_token = "late"
    stub_request(:get, "#{BASE}/posts/1.json").with(headers: { "Authorization" => "Bearer late" }).to_return(json(basic_post))
    e621.posts.get(1)
  end

  def test_authorization_url
    oauth = E621::OAuthClient.new(client_id: "app", redirect_uri: "https://example.com/cb", scopes: %w[openid full])
    request = oauth.create_authorization_url
    params = URI.decode_www_form(URI(request.url).query).to_h
    assert(request.url.start_with?("#{BASE}/oauth/authorize?"))
    assert_equal("app", params["client_id"])
    assert_equal("openid full", params["scope"])
    assert_equal(request.state, params["state"])
    assert_equal("S256", params["code_challenge_method"])
    expected = [Digest::SHA256.digest(request.code_verifier)].pack("m0").tr("+/", "-_").delete("=")
    assert_equal(expected, params["code_challenge"])
  end

  def test_handle_callback_exchanges_without_user_auth
    seen = []
    oauth = E621::OAuthClient.new(client_id: "app", client_secret: "secret", redirect_uri: "https://example.com/cb", on_token: ->(t) { seen << t })
    stub_request(:post, "#{BASE}/oauth/token")
      .with { |req| !req.headers.key?("Authorization") && req.body.include?("code=xyz") && req.body.include?("client_secret=secret") }
      .to_return(json(token))
    result = oauth.handle_callback("https://example.com/cb?code=xyz&state=st", state: "st", code_verifier: "verifier")
    assert_equal("access", result[:access_token])
    assert_equal([result], seen)
    assert_equal(result, oauth.token)
  end

  def test_rejects_bad_callbacks
    oauth = E621::OAuthClient.new(client_id: "app")
    error = assert_raises(E621::OAuthCallbackError) { oauth.handle_callback("code=xyz&state=other", state: "st", code_verifier: "v") }
    assert_equal("invalid_state", error.error)
    error = assert_raises(E621::OAuthCallbackError) { oauth.handle_callback("?error=access_denied&error_description=nope&state=st", state: "st", code_verifier: "v") }
    assert_equal("access_denied", error.error)
    assert_equal("nope", error.error_description)
  end

  def test_refreshes_an_expired_token_once
    oauth = E621::OAuthClient.new(client_id: "app", token: token("old", created_at: Time.now.to_i - 8000))
    stub_request(:post, "#{BASE}/oauth/token").with(body: /grant_type=refresh_token/).to_return do
      sleep(0.05)
      json(token("new"))
    end
    threads = Array.new(3) { Thread.new { oauth.access_token } }
    assert_equal(%w[new new new], threads.map(&:value))
    assert_requested(:post, "#{BASE}/oauth/token", times: 1)
  end

  def test_works_as_an_auth_token
    oauth = E621::OAuthClient.new(client_id: "app", token: token)
    stub_request(:get, "#{BASE}/posts/1.json").with(headers: { "Authorization" => "Bearer access" }).to_return(json(basic_post))
    E621.new(auth_token: oauth.method(:access_token)).posts.get(1)
  end

  def test_token_info_uses_the_bearer_token
    oauth = E621::OAuthClient.new(client_id: "app", token: token)
    stub_request(:get, "#{BASE}/oauth/token/info").with(headers: { "Authorization" => "Bearer access" }).to_return(json({ resource_owner_id: 1 }))
    assert_equal(1, oauth.token_info[:resource_owner_id])
  end

  def test_revoke_clears_the_token
    oauth = E621::OAuthClient.new(client_id: "app", token: token)
    stub_request(:post, "#{BASE}/oauth/revoke").with(body: /token=access/).to_return(json({}))
    oauth.revoke
    assert_nil(oauth.token)
  end

  def test_error_description_in_failed_token_requests
    oauth = E621::OAuthClient.new(client_id: "app")
    stub_request(:post, "#{BASE}/oauth/token").to_return(json({ error: "invalid_grant", error_description: "The code is invalid" }, status: 400))
    error = assert_raises(E621::UnexpectedResponseError) { oauth.exchange_code("bad", "verifier") }
    assert_includes(error.message, "invalid_grant: The code is invalid")
  end
end
