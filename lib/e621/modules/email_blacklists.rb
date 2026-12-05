# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class EmailBlacklists < Base
      sig { params(options: T.untyped).returns(Models::EmailBlacklist) }
      def create(**options)
        wrap(Models::EmailBlacklist, client.email_blacklists_create(email_blacklist: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.email_blacklists_destroy(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::EmailBlacklist]) }
      def search(**options)
        wrap(Models::EmailBlacklist, client.email_blacklists_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
