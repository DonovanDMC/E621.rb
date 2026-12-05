# E621.rb

The most comprehensive wrapper for e621 you'll ever find, for Ruby.

We have as close to 100% coverage of the API as possible. This is the Ruby version of [E621](https://github.com/DonovanDMC/E621), with the same modules, models, and convenience methods.

### This module is not officially supported or endorsed by any of the e621 staff. Do not go to them if something does not work.

Requests are made through [e621_openapi](https://rubygems.org/gems/e621_openapi), which is generated from the [OpenAPI Spec](https://e621.wiki). If a parameter is missing, a path is wrong, a route is missing, etc., then it should be reported to the [spec's repository](https://github.com/DonovanDMC/E621OpenAPI/issues) and not here.

## Installation

Ruby **3.4.1** or higher is required.

```bash
bundle add e621
```

## Usage

This gem is structured with modules corresponding to separate areas of the site. All of them are on the main class:
```ruby
require("e621")

# no options are required, see E621::Options for all of them
e621 = E621.new

e621 = E621.new(
  auth_user: "",
  auth_key:  "",
)

# all of the available modules stem from the main class,
# e.g. e621.posts.METHOD, e621.users.METHOD
posts = e621.posts.search(tags: "fox rating:s", limit: 10)
post = e621.posts.get(123) # nil if it doesn't exist
post&.favorite
```

Options are keyword arguments. Search options are passed flat, the same as e621's own `search[...]` parameters without the prefix, so `search[name_matches]` is `name_matches:`. The same goes for create and update options, e.g. `artist[name]` is `name:`.
```ruby
e621.artists.search(name: "zackary911", limit: 5)
e621.artists.create(name: "fox", other_names: ["vulpine"])
```

Returned records are models, with every attribute of the response as a method (`post.id`, `artist.name`), `[]` and `to_h` for the raw data, and convenience methods that call back into the modules, like `post.update(tag_string_diff: "fox")` or `artist.revert(version_id)`.

Responses that aren't successful raise `E621::UnexpectedResponseError` (a subclass of `E621OpenAPI::Error`), with the `status`, the parsed `body`, and the `request` and `response`. Lookups by ID or name return `nil` on 404 instead.

### Bearer Tokens & OAuth

Instead of `auth_user`/`auth_key`, you can authenticate with a bearer token (e.g. an OAuth access token). It can be a string, or a proc or method that returns one, which is called for every request. If both are given, the bearer token wins.
```ruby
e621 = E621.new(auth_token: "...")
```

`E621::OAuthClient` handles the OAuth 2.0 authorization code flow (with PKCE) for you, and keeps the access token refreshed. **OAuth has not been publicly released on e621 yet.**
```ruby
oauth = E621::OAuthClient.new(
  client_id:     "",
  client_secret: "", # leave out for public clients
  redirect_uri:  "https://example.com/callback",
  scopes:        %w[openid full],
  token:         saved_token, # optional, restore a previous token
  on_token:      ->(token) { save_token(token) }, # called when the token is exchanged, refreshed, or revoked
)

# keep state & code_verifier (e.g. in the session), and send the user to url
request = oauth.create_authorization_url

# once they're redirected back, this checks the state and exchanges the code
oauth.handle_callback(callback_url, state: request.state, code_verifier: request.code_verifier)

# access_token refreshes the token when it's about to expire
e621 = E621.new(auth_token: oauth.method(:access_token))

oauth.user_info
oauth.revoke
```

### Default Post Format

Post-returning methods (`posts.get`, `posts.search`, `favorites.search`, `popular.get`, `iqdb.get`/`.post`, and convenience methods on returned posts like `post.update`) accept `v1:`/`mode:` and default to the basic format when they're left out (`v1: true` returns the deprecated legacy format). Set `default_post_format` once to change that default everywhere:
```ruby
e621 = E621.new(default_post_format: { mode: "extended" })

post = e621.posts.get(123) # E621::Models::ExtendedPost
post&.update(tag_string_diff: "fox") # also an ExtendedPost

# a per-call option still overrides the default for that one call
legacy = e621.posts.get(123, v1: true) # E621::Models::Post
```

### Ratelimit Handling

Every request that comes back `429 Too Many Requests` is retried automatically, waiting for the duration in the response's `Retry-After` header (or an exponential backoff starting at `retry_delay` seconds if that header is missing). If it's still ratelimited after `max_retries` attempts, or `retry` is turned off, an `E621::RatelimitError` (see `retry_after`) is raised instead:
```ruby
e621 = E621.new(
  ratelimit: {
    max_retries:     5,  # default: 3
    retry_delay:     2,  # default: 1 (seconds, doubled per attempt as a fallback)
    max_retry_delay: 30, # default: 60 (seconds, caps both the header and the fallback)
    on_ratelimit:    ->(info) { warn("ratelimited, retrying in #{info.retry_after}s") },
  },
)

begin
  e621.posts.get(123)
rescue E621::RatelimitError => e
  warn("still ratelimited, retry after #{e.retry_after}s")
end
```
Set `ratelimit: { retry: false }` to disable automatic retries and raise `E621::RatelimitError` on the first `429`.

### Logging

Pass a `Logger` as `logger:` to log every request and response at debug level.

## Types

The gem is typed with [Sorbet](https://sorbet.org). Model attributes are typed from the spec's schemas in `rbi/e621/attributes.rbi`, which [Tapioca](https://github.com/Shopify/tapioca) picks up automatically when it generates the gem's RBI.

## Raw Client

The request methods this gem is built on come from [e621_openapi](https://rubygems.org/gems/e621_openapi). If you only need the raw requests, without models, convenience methods, or ratelimit handling, you can use it on its own, or through `e621.client`, which has a method for every operation:
```ruby
e621.client.posts_index(tags: "fox", limit: 10) # an array of hashes
```

## Development

```bash
bundle exec rake           # rubocop, zeitwerk, tests, and sorbet
bundle exec rake generate  # regenerate rbi/e621/attributes.rbi after updating e621_openapi
bin/tapioca gems           # regenerate the gem RBIs after updating dependencies
```

Tests live under `test/` and run on minitest, with requests stubbed by WebMock. `test/operations_test.rb` checks that every operation the modules call, and every schema the models use, still exists in the installed e621_openapi.

Releases are published to RubyGems by `.github/workflows/publish.yml` when a GitHub release is published, through [trusted publishing](https://guides.rubygems.org/trusted-publishing/).
