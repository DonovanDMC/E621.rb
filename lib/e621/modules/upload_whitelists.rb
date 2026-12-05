# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class UploadWhitelists < Base
      sig { params(url: String).returns(T.untyped) }
      def check(url)
        client.upload_whitelists_is_allowed(url: url)
      end

      sig { params(options: T.untyped).returns(Models::UploadWhitelist) }
      def create(**options)
        wrap(Models::UploadWhitelist, client.upload_whitelists_create(upload_whitelist: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.upload_whitelists_destroy(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::UploadWhitelist]) }
      def search(**options)
        wrap(Models::UploadWhitelist, client.upload_whitelists_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.upload_whitelists_update(id, upload_whitelist: options)
        nil
      end
    end
  end
end
