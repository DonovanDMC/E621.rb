# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class DMails < Base
      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.dmails_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::DMail)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::DMail, client.dmails_show(id))
        end
      end

      sig { returns(NilClass) }
      def mark_all_read
        client.dmails_mark_all_as_read
        nil
      end

      sig { params(id: Integer).returns(NilClass) }
      def mark_read(id)
        client.dmails_mark_as_read(id)
        nil
      end

      sig { params(id: Integer).returns(NilClass) }
      def mark_unread(id)
        client.dmails_mark_as_unread(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::DMail]) }
      def search(**options)
        wrap(Models::DMail, client.dmails_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
