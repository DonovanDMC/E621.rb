# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Comments < Base
      sig { params(options: T.untyped).returns(Models::Comment) }
      def create(**options)
        wrap(Models::Comment, client.comments_create(comment: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.comments_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.untyped) }
      def for_post(id)
        client.comments_for_post(id)
      end

      sig { params(id: Integer).returns(T.nilable(Models::Comment)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::Comment, client.comments_show(id))
        end
      end

      sig { params(id: Integer).returns(Models::Comment) }
      def hide(id)
        wrap(Models::Comment, client.comments_hide(id))
      end

      sig { params(id: Integer, type: T.untyped).returns(T.untyped) }
      def mark(id, type)
        client.comments_warning(id, record_type: type)
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Comment]) }
      def search(**options)
        wrap(Models::Comment, client.comments_index(**prefix(options, :search, %i[limit page group_by])))
      end

      sig { params(id: Integer).returns(Models::Comment) }
      def unhide(id)
        wrap(Models::Comment, client.comments_unhide(id))
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.comments_update(id, comment: options)
        nil
      end
    end
  end
end
