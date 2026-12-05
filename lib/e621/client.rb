# frozen_string_literal: true
# typed: strict

require("net/http")

class E621
  # The e621_openapi client, with bearer tokens, ratelimit retries, logging, and the Location of redirects.
  class Client < E621OpenAPI::Client
    extend(T::Sig)

    sig { returns(Options) }
    attr_reader(:options)

    sig { params(options: Options).void }
    def initialize(options)
      @options = options
      super(
        user_agent:   options.resolved_user_agent,
        base_url:     options.base_url,
        open_timeout: options.request_timeout,
        read_timeout: options.request_timeout,
      )
    end

    sig { returns(T.nilable(String)) }
    def authorization
      token = options.auth_token
      token = token.call if token.is_a?(Proc) || token.is_a?(Method)
      return "Bearer #{token}" if token && !token.empty?
      user = options.auth_user
      key = options.auth_key
      "Basic #{["#{user}:#{key}"].pack('m0')}" if user && key
    end

    sig { returns(String) }
    def inspect
      "#<#{self.class} base_url=#{base_url} auth_user=#{options.auth_user.inspect}>"
    end

    private

    # replaces E621OpenAPI::Client#request, which has no way to add a bearer token or retry
    sig { params(method: Symbol, path: String, query: T.nilable(T::Hash[Symbol, T.untyped]), body: T.nilable(T::Hash[Symbol, T.untyped]), body_type: T.nilable(String)).returns(T.untyped) }
    def request(method, path, query: nil, body: nil, body_type: nil)
      uri = base_url.dup
      uri.path = path
      pairs = flatten(query)
      uri.query = URI.encode_www_form(pairs) unless pairs.empty?

      req = REQUESTS.fetch(method).new(uri)
      req["User-Agent"] = user_agent
      req["Accept"] = "application/json"
      # encoded once, files can't be read again for a retry
      encode_body(req, body, body_type) if body_type

      ratelimit = options.ratelimit
      attempt = 0
      loop do
        # per attempt, so a refreshed token is picked up
        authorization = self.authorization
        authorization ? req["Authorization"] = authorization : req.delete("Authorization")
        log("-> #{req.method} #{uri}")
        response = Net::HTTP.start(uri.host, uri.port, use_ssl: uri.scheme == "https", open_timeout: options.request_timeout, read_timeout: options.request_timeout) do |http|
          http.request(req)
        end
        log("<- #{req.method} #{uri} #{response.code} #{response.message}")
        return handle(req, response) unless response.is_a?(Net::HTTPTooManyRequests)

        retry_after = RatelimitError.parse_retry_after(response)
        will_retry = ratelimit.retry && attempt < ratelimit.max_retries
        ratelimit.on_ratelimit&.call(RatelimitInfo.new(
                                       attempt:     attempt + 1,
                                       max_retries: ratelimit.max_retries,
                                       request:     req,
                                       response:    response,
                                       retry_after: retry_after,
                                       will_retry:  will_retry,
                                     ))
        raise(RatelimitError.new(req, response, parse(response))) unless will_retry

        delay = [retry_after || (ratelimit.retry_delay * (2**attempt)), ratelimit.max_retry_delay].min
        log("<- #{req.method} #{uri} ratelimited, retrying in #{delay}s (attempt #{attempt + 1}/#{ratelimit.max_retries})")
        sleep(delay)
        attempt += 1
      end
    end

    sig { params(req: Net::HTTPRequest, response: Net::HTTPResponse).returns(T.untyped) }
    def handle(req, response)
      case response
      when Net::HTTPSuccess then parse(response)
      when Net::HTTPRedirection then response["Location"]
      else raise(UnexpectedResponseError.new(req, response, parse(response)))
      end
    end

    sig { params(message: String).void }
    def log(message)
      options.logger&.debug("E621") { message }
    end
  end
end
