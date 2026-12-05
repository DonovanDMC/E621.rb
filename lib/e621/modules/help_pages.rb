# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class HelpPages < Base
      sig { params(options: T.untyped).returns(Models::HelpPage) }
      def create(**options)
        wrap(Models::HelpPage, client.help_create(help_page: options))
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.help_destroy(id)
        nil
      end

      sig { params(id: T.any(Integer, String)).returns(T.nilable(Models::HelpPage)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::HelpPage, client.help_show(id))
        end
      end

      sig { returns(Models::HelpPage) }
      def landing
        wrap(Models::HelpPage, client.help_index)
      end

      sig { returns(T::Array[Models::HelpPage]) }
      def list
        wrap(Models::HelpPage, client.help_list)
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.help_update(id, help_page: options)
        nil
      end
    end
  end
end
