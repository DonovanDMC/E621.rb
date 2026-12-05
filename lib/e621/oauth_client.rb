# frozen_string_literal: true
# typed: strict

require("digest")
require("securerandom")
require("uri")

class E621
  # Handles the OAuth 2.0 authorization code flow (with PKCE), and keeps the access token refreshed.
  #
  #   oauth = E621::OAuthClient.new(client_id: "", redirect_uri: "https://example.com/callback", scopes: %w[openid full])
  #   request = oauth.create_authorization_url # keep state & code_verifier, send the user to url
  #   oauth.handle_callback(callback_url, state: request.state, code_verifier: request.code_verifier)
  #   e621 = E621.new(auth_token: oauth.method(:access_token))
  class OAuthClient
    extend(T::Sig)

    Token = T.type_alias { T::Hash[Symbol, T.untyped] }

    class AuthorizationRequest < T::Struct
      const(:code_verifier, String)
      const(:redirect_uri, T.nilable(String))
      const(:state, String)
      const(:url, String)
    end

    sig { returns(String) }
    attr_reader(:client_id)

    sig { returns(T.nilable(String)) }
    attr_reader(:redirect_uri)

    # seconds before expiry that the token is refreshed
    sig { returns(Numeric) }
    attr_reader(:refresh_leeway)

    sig { returns(T::Array[String]) }
    attr_reader(:scopes)

    sig { returns(T.nilable(Token)) }
    attr_reader(:token)

    # +token+ restores a previous token. +on_token+ is called when the token is exchanged, refreshed, or revoked.
    # Everything else is passed to E621.new, e.g. base_url, user_agent, ratelimit.
    sig do
      params(
        client_id:      String,
        client_secret:  T.nilable(String),
        redirect_uri:   T.nilable(String),
        scopes:         T::Array[String],
        token:          T.nilable(Token),
        on_token:       T.nilable(T.proc.params(token: T.nilable(Token)).void),
        refresh_leeway: Numeric,
        options:        T.untyped,
      ).void
    end
    def initialize(client_id:, client_secret: nil, redirect_uri: nil, scopes: [], token: nil, on_token: nil, refresh_leeway: 60, **options)
      @client_id = client_id
      @client_secret = client_secret
      @redirect_uri = redirect_uri
      @scopes = scopes
      @token = token
      @on_token = on_token
      @refresh_leeway = refresh_leeway
      @mutex = T.let(Mutex.new, Mutex)
      # the token endpoints authenticate the application, never the user
      @app = T.let(E621.new(**options), E621)
      @user = T.let(E621.new(**options, auth_token: -> { access_token }), E621)
    end

    sig { params(code_verifier: String).returns(String) }
    def self.create_code_challenge(code_verifier)
      [Digest::SHA256.digest(code_verifier)].pack("m0").tr("+/", "-_").delete("=")
    end

    sig { returns(String) }
    def self.create_code_verifier
      SecureRandom.urlsafe_base64(32)
    end

    sig { returns(String) }
    def self.create_state
      SecureRandom.urlsafe_base64(16)
    end

    sig { returns(String) }
    def base_url
      @app.options.base_url
    end

    sig { returns(T.nilable(Time)) }
    def expires_at
      token = @token
      return nil if token.nil?
      Time.at(token[:created_at] + token[:expires_in])
    end

    sig { returns(T::Boolean) }
    def expired?
      expires_at = self.expires_at
      expires_at.nil? || Time.now >= expires_at - refresh_leeway
    end

    # prompt is one of none, login, consent, select_account
    sig do
      params(
        code_verifier: String,
        state:         String,
        redirect_uri:  T.nilable(String),
        scopes:        T::Array[String],
        nonce:         T.nilable(String),
        prompt:        T.nilable(String),
      ).returns(AuthorizationRequest)
    end
    def create_authorization_url(code_verifier: self.class.create_code_verifier, state: self.class.create_state, redirect_uri: self.redirect_uri, scopes: self.scopes, nonce: nil, prompt: nil)
      params = {
        response_type:         "code",
        client_id:             client_id,
        redirect_uri:          redirect_uri,
        scope:                 scopes.empty? ? nil : scopes.join(" "),
        state:                 state,
        code_challenge:        self.class.create_code_challenge(code_verifier),
        code_challenge_method: "S256",
        nonce:                 nonce,
        prompt:                prompt,
      }.compact
      url = URI.join(base_url, "/oauth/authorize")
      url.query = URI.encode_www_form(params)
      AuthorizationRequest.new(code_verifier: code_verifier, redirect_uri: redirect_uri, state: state, url: url.to_s)
    end

    sig { returns(T::Hash[Symbol, T.untyped]) }
    def discovery
      @app.doorkeeper_openid_connect_discovery.provider
    end

    sig { params(code: String, code_verifier: String, redirect_uri: T.nilable(String)).returns(Token) }
    def exchange_code(code, code_verifier, redirect_uri = self.redirect_uri)
      token = @app.doorkeeper_tokens.create(grant_type: "authorization_code", code: code, code_verifier: code_verifier, redirect_uri: redirect_uri, **client_auth)
      self.token = token
      token
    end

    # Refreshes the token first if it's about to expire.
    sig { returns(String) }
    def access_token
      token = require_token
      return refresh[:access_token] if expired?
      token[:access_token]
    end

    # +callback_url+ can be the full url e621 redirected to, or just its query string.
    sig { params(callback_url: T.any(String, URI::Generic), state: String, code_verifier: String, redirect_uri: T.nilable(String)).returns(Token) }
    def handle_callback(callback_url, state:, code_verifier:, redirect_uri: self.redirect_uri)
      query = callback_url.is_a?(URI::Generic) ? callback_url.query : callback_url
      query = URI(query).query if query&.match?(/\A[a-z][\d+.a-z-]*:/i)
      params = URI.decode_www_form(query.to_s.delete_prefix("?")).to_h
      error = params["error"]
      raise(OAuthCallbackError.new(error, params["error_description"], params["state"])) if error
      raise(OAuthCallbackError.new("invalid_state", "The callback's state does not match the expected state.", params["state"])) if params["state"] != state
      code = params["code"]
      raise(OAuthCallbackError.new("invalid_request", "The callback is missing the authorization code.", params["state"])) if code.nil? || code.empty?
      exchange_code(code, code_verifier, redirect_uri)
    end

    sig { params(token: T.nilable(String)).returns(T::Hash[Symbol, T.untyped]) }
    def introspect(token = nil)
      @app.doorkeeper_tokens.introspect(token: token || require_token[:access_token], **client_auth)
    end

    # Concurrent calls share one refresh.
    sig { params(scopes: T.nilable(T::Array[String])).returns(Token) }
    def refresh(scopes = nil)
      previous = @token
      @mutex.synchronize do
        # another thread refreshed it while this one waited
        current = @token
        return current if current && !current.equal?(previous)
        token = @app.doorkeeper_tokens.create(grant_type: "refresh_token", refresh_token: require_token[:refresh_token], scope: scopes&.join(" "), **client_auth)
        self.token = token
        token
      end
    end

    sig { void }
    def revoke
      @app.doorkeeper_tokens.revoke(token: require_token[:access_token], token_type_hint: "access_token", **client_auth)
      self.token = nil
    end

    sig { params(token: T.nilable(Token)).void }
    def token=(token)
      @token = token
      @on_token&.call(token)
    end

    sig { returns(T::Hash[Symbol, T.untyped]) }
    def token_info
      @user.doorkeeper_token_info.get
    end

    sig { returns(T::Hash[Symbol, T.untyped]) }
    def user_info
      @user.doorkeeper_openid_connect_userinfo.get
    end

    sig { returns(String) }
    def inspect
      "#<#{self.class} client_id=#{client_id.inspect} base_url=#{base_url}>"
    end

    private

    sig { returns(T::Hash[Symbol, String]) }
    def client_auth
      secret = @client_secret
      secret ? { client_id: client_id, client_secret: secret } : { client_id: client_id }
    end

    sig { returns(Token) }
    def require_token
      @token || raise(Error, "No OAuth token is available, the user must authorize first.")
    end
  end
end
