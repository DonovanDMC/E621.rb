# frozen_string_literal: true
# typed: strict

class E621
  # Raised for failures that aren't an unexpected response, like an upload that failed to process.
  class Error < StandardError; end
end
