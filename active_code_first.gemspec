# frozen_string_literal: true

require_relative "lib/active_code_first/version"

Gem::Specification.new do |spec|
  spec.name = "active_code_first"
  spec.version = ActiveCodeFirst::VERSION
  spec.authors = ["ActiveCodeFirst Contributors"]
  spec.email = ["developers@example.com"]

  spec.summary = "A Code First approach for defining data models across multiple Ruby ORMs"
  spec.description = <<~DESC
    ActiveCodeFirst provides a unified "Code First" approach for defining data models 
    across multiple Ruby ORMs. Inspired by Redcord's explicit schema definition and 
    following a plugin architecture pattern, it allows you to define models once and 
    use them with ActiveRecord, Sequel, DataMapper, and other ORMs through adapter gems.
  DESC
  spec.homepage = "https://github.com/yourusername/active_code_first"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.3.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/yourusername/active_code_first"
  spec.metadata["changelog_uri"] = "https://github.com/yourusername/active_code_first/blob/main/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  spec.files = Dir.glob("{lib,spec,features}/**/*") + %w[
    README.md
    LICENSE
    CHANGELOG.md
    Rakefile
  ]
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Runtime dependencies
  # None - pure Ruby core gem

  # Development dependencies
  spec.add_development_dependency "rake", "~> 13.0"
  spec.add_development_dependency "rspec", "~> 3.12"
  spec.add_development_dependency "cucumber", "~> 9.0"
  spec.add_development_dependency "rubocop", "~> 1.50"
  spec.add_development_dependency "rubocop-rspec", "~> 2.20"
  spec.add_development_dependency "yard", "~> 0.9"
end
