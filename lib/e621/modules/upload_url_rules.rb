# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class UploadUrlRules < Base
      sig { params(url: String).returns(T.untyped) }
      def check(url)
        client.upload_url_rules_check(url: url)
      end

      sig { params(options: T.untyped).returns(T::Array[Models::UploadURLRule]) }
      def search(**options)
        wrap(Models::UploadURLRule, client.upload_url_rules_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
