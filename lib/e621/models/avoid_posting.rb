# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class AvoidPosting < Base
      schema("AvoidPosting")

      sig { returns(NilClass) }
      def delete
        e621.avoid_postings.delete(id)
      end

      sig { returns(NilClass) }
      def destroy
        e621.avoid_postings.destroy(id)
      end

      sig { returns(NilClass) }
      def undelete
        e621.avoid_postings.undelete(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.avoid_postings.update(id, **options)
      end
    end
  end
end
