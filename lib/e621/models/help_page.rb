# frozen_string_literal: true
# typed: strict

class E621
  module Models
    class HelpPage < Base
      schema("HelpPage")

      sig { returns(NilClass) }
      def delete
        e621.help_pages.delete(id)
      end

      sig { params(options: T.untyped).returns(NilClass) }
      def update(**options)
        e621.help_pages.update(id, **options)
      end
    end
  end
end
