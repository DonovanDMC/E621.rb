# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class Artist < Base
      schema("Artist")

      sig { returns(NilClass) }
      def delete
        e621.artists.delete(id)
      end

      sig { params(version_id: Integer).returns(NilClass) }
      def revert(version_id)
        e621.artists.revert(id, version_id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.artists.update(id, **options)
      end
    end
  end
end
