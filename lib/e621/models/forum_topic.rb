# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class ForumTopic < Base
      schema("ForumTopic")

      sig { returns(NilClass) }
      def delete
        e621.forum_topics.delete(id)
      end

      sig { returns(Models::ForumTopic) }
      def hide
        e621.forum_topics.hide(id)
      end

      sig { returns(Models::ForumTopic) }
      def subscribe
        e621.forum_topics.subscribe(id)
      end

      sig { returns(Models::ForumTopic) }
      def unhide
        e621.forum_topics.unhide(id)
      end

      sig { returns(Models::ForumTopic) }
      def unsubscribe
        e621.forum_topics.unsubscribe(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.forum_topics.update(id, **options)
      end
    end
  end
end
