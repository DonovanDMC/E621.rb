# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class PostVersions < Base
      sig { params(id: Integer).returns(String) }
      def hide(id)
        client.post_versions_hide(id)
      end

      sig { params(options: T.untyped).returns(T::Array[Models::PostVersion]) }
      def search(**options)
        wrap(Models::PostVersion, client.post_versions_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(NilClass) }
      def undo(id)
        client.post_versions_undo(id)
        nil
      end

      sig { params(id: Integer).returns(String) }
      def unhide(id)
        client.post_versions_unhide(id)
      end
    end
  end
end
