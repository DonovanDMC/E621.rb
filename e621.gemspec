# frozen_string_literal: true

require_relative("lib/e621/version")

Gem::Specification.new do |spec|
  spec.name = "e621"
  spec.version = E621::Constants::VERSION
  spec.authors = ["Donovan_DMC"]
  spec.email = ["hewwo@yiff.rocks"]

  spec.summary = "The most comprehensive wrapper for e621 you'll ever find."
  spec.description = "A Ruby client for the e621.net API, with models and convenience methods, built on e621_openapi."
  spec.homepage = E621::Constants::WEBSITE
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.4.1"

  spec.metadata["allowed_push_host"] = "https://rubygems.org"
  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = spec.homepage
  spec.metadata["bug_tracker_uri"] = "#{spec.homepage}/issues"
  spec.metadata["rubygems_mfa_required"] = "true"

  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .git .github/ .rubocop.yml .ruby-version Rakefile scripts/ sorbet/ test/])
    end
  end
  spec.require_paths = ["lib"]

  spec.add_dependency("e621_openapi", "~> 1.0", ">= 1.0.391")
  spec.add_dependency("sorbet-runtime")
  spec.add_dependency("zeitwerk", "~> 2.6")
end
