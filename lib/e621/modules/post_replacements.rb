# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class PostReplacements < Base
      sig { params(id: Integer).returns(NilClass) }
      def approve(id)
        client.post_replacements_approve(id)
        nil
      end

      sig { params(options: T.untyped).returns(T.untyped) }
      def create(**options)
        client.post_replacements_create(post_replacement: options)
      end

      sig { params(id: Integer).returns(NilClass) }
      def delete(id)
        client.post_replacements_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(Models::Post) }
      def promote(id)
        # there's no v1 param, but the response is legacy shaped
        Models::Post.new(e621, client.post_replacements_promote(id)[:post])
      end

      sig { params(id: Integer).returns(NilClass) }
      def reject(id)
        client.post_replacements_reject(id)
        nil
      end

      sig { params(options: T.untyped).returns(T::Array[Models::PostReplacement]) }
      def search(**options)
        wrap(Models::PostReplacement, client.post_replacements_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(NilClass) }
      def toggle_penalize(id)
        client.post_replacements_toggle_penalize(id)
        nil
      end

      sig { params(id: Integer, new_post_id: Integer).returns(NilClass) }
      def transfer(id, new_post_id)
        client.post_replacements_transfer(id, new_post_id: new_post_id)
        nil
      end
    end
  end
end
