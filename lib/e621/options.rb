# frozen_string_literal: true
# typed: strict

require("logger")

class E621
  class Options < T::Struct
    extend(T::Sig)

    # a proc, or a method like OAuthClient#access_token
    AuthToken = T.type_alias { T.nilable(T.any(String, T.proc.returns(T.nilable(String)), Method)) }

    # read at request time, so the auth can be changed after construction
    prop(:auth_user, T.nilable(String))
    prop(:auth_key, T.nilable(String))
    # a bearer token (e.g. an OAuth access token), or a proc returning one, called for every request
    # takes priority over auth_user/auth_key
    prop(:auth_token, AuthToken)
    const(:base_url, String, default: Constants::DEFAULT_BASE_URL)
    const(:default_post_format, PostFormat, factory: -> { PostFormat.new })
    # requests and responses are logged at debug level
    const(:logger, T.nilable(Logger))
    const(:ratelimit, RatelimitOptions, factory: -> { RatelimitOptions.new })
    # in seconds
    const(:request_timeout, Numeric, default: 30)
    const(:user_agent, T.nilable(String))

    sig { returns(String) }
    def resolved_user_agent
      user_agent || (auth_user ? Constants::USER_AGENT.sub(/\)\z/, "; \"#{auth_user}\")") : Constants::USER_AGENT)
    end
  end
end
