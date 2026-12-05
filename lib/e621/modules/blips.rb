# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Blips < Base
      sig { params(options: T.untyped).returns(Models::Blip) }
      def create(**options)
        wrap(Models::Blip, client.blips_create(blip: options))
      end

      sig { params(id: Integer).returns(String) }
      def delete(id)
        client.blips_delete(id)
      end

      sig { params(id: Integer).returns(NilClass) }
      def destroy(id)
        client.blips_destroy(id)
        nil
      end

      sig { params(id: Integer).returns(T.nilable(Models::Blip)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::Blip, client.blips_show(id))
        end
      end

      sig { params(id: Integer, type: T.untyped).returns(T.untyped) }
      def mark(id, type)
        client.blips_warning(id, record_type: type)
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Blip]) }
      def search(**options)
        wrap(Models::Blip, client.blips_index(**prefix(options, :search, %i[limit page])))
      end

      sig { params(id: Integer).returns(String) }
      def undelete(id)
        client.blips_undelete(id)
      end

      sig { params(id: Integer, options: T.untyped).returns(NilClass) }
      def update(id, **options)
        client.blips_update(id, blip: options)
        nil
      end
    end
  end
end
