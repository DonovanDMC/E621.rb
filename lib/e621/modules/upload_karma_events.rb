# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class UploadKarmaEvents < Base
      sig { params(options: T.untyped).returns(T::Array[Models::UploadKarmaEvent]) }
      def search(**options)
        wrap(Models::UploadKarmaEvent, client.upload_karma_events_index(**prefix(options, :search, %i[limit page])))
      end
    end
  end
end
