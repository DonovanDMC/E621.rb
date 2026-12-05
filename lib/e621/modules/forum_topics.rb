# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class ForumTopics < Base
      # original_post_attributes is a hash of body (and id, for updates)
      sig { params(options: T.untyped).returns(Models::ForumTopic) }
      def create(**options)
        wrap(Models::ForumTopic, client.forum_topics_create(forum_topic: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.forum_topics_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::ForumTopic)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::ForumTopic, client.forum_topics_show(id))
        end
      end

      sig { params(id: Integer).returns(Models::ForumTopic) }
      def hide(id)
        wrap(Models::ForumTopic, client.forum_topics_hide(id))
      end

      sig { returns(NilClass) }
      def mark_all_read
        client.forum_topics_mark_all_as_read
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::ForumTopic]) }
      def search(**options)
        wrap(Models::ForumTopic, client.forum_topics_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(Models::ForumTopic) }
      def subscribe(id)
        wrap(Models::ForumTopic, client.forum_topics_subscribe(id))
      end

      sig { params(id: Integer).returns(Models::ForumTopic) }
      def unhide(id)
        wrap(Models::ForumTopic, client.forum_topics_unhide(id))
      end

      sig { params(id: Integer).returns(Models::ForumTopic) }
      def unsubscribe(id)
        wrap(Models::ForumTopic, client.forum_topics_unsubscribe(id))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.forum_topics_update(id, forum_topic: options)
        nil
      end
    end
  end
end
