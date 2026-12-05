# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class AvoidPostings < Base
      # artist_attributes is a hash of name, other_names_string, other_names, group_name, and linked_user_id
      sig { params(options: T.untyped).returns(Models::AvoidPosting) }
      def create(**options)
        wrap(Models::AvoidPosting, client.avoid_postings_create(avoid_posting: options))
      end

      sig { params(id_or_name: T.any(String, Integer)).returns(NilClass) }
      def delete(id_or_name)
        client.avoid_postings_delete(id_or_name)
        nil
      end

      sig { params(id_or_name: T.any(String, Integer)).returns(NilClass) }
      def destroy(id_or_name)
        client.avoid_postings_destroy(id_or_name)
        nil
      end

      sig { params(id_or_name: T.any(Integer, String)).returns(T.nilable(Models::AvoidPosting)) }
      def get(id_or_name)
        nil_on_not_found do
          wrap(Models::AvoidPosting, client.avoid_postings_show(id_or_name))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::AvoidPosting]) }
      def search(**options)
        wrap(Models::AvoidPosting, client.avoid_postings_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id_or_name: T.any(String, Integer)).returns(NilClass) }
      def undelete(id_or_name)
        client.avoid_postings_undelete(id_or_name)
        nil
      end

      sig { params(id_or_name: T.any(String, Integer), options: T.untyped).returns(NilClass) }
      def update(id_or_name, **options)
        client.avoid_postings_update(id_or_name, avoid_posting: options)
        nil
      end
    end
  end
end
