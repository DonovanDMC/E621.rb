# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class UploadWhitelist < Base
      schema("UploadWhitelist")

      sig { returns(NilClass) }
      def delete
        e621.upload_whitelists.delete(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.upload_whitelists.update(id, **options)
      end
    end
  end
end
