# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class PostFlags < Base
      sig { params(id: Integer).returns(Models::PostFlag) }
      def clear_note(id)
        wrap(Models::PostFlag, client.post_flags_clear_note(id))
      end

      sig { params(options: T.untyped).returns(Models::PostFlag) }
      def create(**options)
        wrap(Models::PostFlag, client.post_flags_create(post_flag: options))
      end

      sig { params(id: Integer).returns(T.nilable(Models::PostFlag)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::PostFlag, client.post_flags_show(id))
        end
      end

      sig { params(post_id: Integer).returns(T.untyped) }
      def resolve(post_id)
        client.post_flags_destroy(post_id)
      end

      sig { params(options: T.untyped).returns(T::Array[Models::PostFlag]) }
      def search(**options)
        wrap(Models::PostFlag, client.post_flags_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
