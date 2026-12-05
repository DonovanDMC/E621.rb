# frozen_string_literal: true
# typed: strict

class E621
  module Modules
    class Uploads < Base
      # Uploads are processed asynchronously, if the upload isn't finished right away this waits for it (see +Uploads.wait+).
      # Uploads a post, waits for it to finish processing (see wait), and returns it in the default post format.
      # The file can be any IO, e.g. File.open("fox.png", "rb").
      sig { params(wait: T::Hash[Symbol, T.untyped], options: T.untyped).returns(Models::PostActions) }
      def create(wait: {}, **options)
        data = client.uploads_create(upload: options)
        post_id = data[:post_id] || wait(data[:upload_id], **wait).post_id
        e621.posts.get(post_id) || raise(Error, "Post not found after upload: #{post_id}")
      end

      sig { params(id: Integer).returns(T.nilable(Models::Upload)) }
      def get(id)
        nil_on_not_found do
          wrap(Models::Upload, client.uploads_show(id))
        end
      end

      sig { params(options: T.untyped).returns(T::Array[Models::Upload]) }
      def search(**options)
        wrap(Models::Upload, client.uploads_index(**prefix(options, :search, %i[limit page])))
      end

      # Waits for an upload to finish processing. Throws if it fails, turns out to be a duplicate, or doesn't finish within the timeout.
      # Polls the upload every +interval+ seconds until it's done, for up to +timeout+ seconds.
      sig { params(id: Integer, interval: Numeric, timeout: Numeric).returns(Models::Upload) }
      def wait(id, interval: 2, timeout: 300)
        deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + timeout
        loop do
          upload = get(id) || raise(Error, "Upload not found: #{id}")
          return upload if upload.status == "completed" && upload.post_id
          raise(Error, "Upload #{id} failed: #{upload.error_message || 'unknown error'}") if upload.status == "failed"
          raise(Error, "Upload #{id} is a duplicate of post ##{upload.duplicate_post_id}") if upload.status.start_with?("duplicate")
          raise(Error, "Upload #{id} did not finish processing in time (status: #{upload.status})") if Process.clock_gettime(Process::CLOCK_MONOTONIC) + interval > deadline
          sleep(interval)
        end
      end
    end
  end
end
