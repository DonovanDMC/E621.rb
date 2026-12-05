# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class NewsUpdate < Base
      schema("NewsUpdate")

      sig { returns(NilClass) }
      def delete
        e621.news_updates.delete(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.news_updates.update(id, **options)
      end
    end
  end
end
