# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class PostEvents < Base
      sig { params(options: T.untyped).returns(T::Array[Models::PostEvent]) }
      def search(**options)
        data = client.post_events_index(**prefix(options, :search, %i[limit page v1]))
        wrap(Models::PostEvent, options[:v1] ? data[:post_events] : data)
      end
    end
  end
end
