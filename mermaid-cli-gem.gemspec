# frozen_string_literal: true

require_relative "lib/mermaid/cli/gem/version"

Gem::Specification.new do |spec|
  spec.name = "mermaid-cli-gem"
  spec.version = Mermaid::Cli::Gem::VERSION
  spec.authors = ["Mermaid CLI Gem Contributors"]
  spec.email = ["info@example.com"]

  spec.summary = "Ruby wrapper for mermaid-cli (mmdc) command-line tool"
  spec.description = "A Ruby gem that wraps the mermaid-cli (mmdc) command-line tool, providing a Ruby-friendly interface for generating diagrams from Mermaid definitions. Supports SVG, PNG, and PDF output formats."
  spec.homepage = "https://github.com/example/mermaid-cli-gem"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/example/mermaid-cli-gem"
  spec.metadata["changelog_uri"] = "https://github.com/example/mermaid-cli-gem/blob/master/CHANGELOG.md"

  # Specify which files should be added to the gem when it is released.
  # The `git ls-files -z` loads the files in the RubyGem that have been added into git.
  gemspec = File.basename(__FILE__)
  spec.files = IO.popen(%w[git ls-files -z], chdir: __dir__, err: IO::NULL) do |ls|
    ls.readlines("\x0", chomp: true).reject do |f|
      (f == gemspec) ||
        f.start_with?(*%w[bin/ Gemfile .gitignore .rspec spec/ .github/ features/])
    end
  end
  spec.bindir = "exe"
  spec.executables = spec.files.grep(%r{\Aexe/}) { |f| File.basename(f) }
  spec.require_paths = ["lib"]

  # Runtime dependencies
  spec.add_dependency "thor", "~> 1.3"

  # Development dependencies
  spec.add_development_dependency "rspec", "~> 3.12"
  spec.add_development_dependency "cucumber", "~> 9.0"
  spec.add_development_dependency "rake", "~> 13.0"

  # For more information and examples about making a new gem, check out our
  # guide at: https://bundler.io/guides/creating_gem.html
end
