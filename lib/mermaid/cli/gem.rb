# frozen_string_literal: true

require_relative "gem/version"
require_relative "gem/runner"
require_relative "gem/installer"
require_relative "gem/cli"

module Mermaid
  module Cli
    module Gem
      class Error < StandardError; end
      class MmdcNotFoundError < Error; end
      class InvalidInputError < Error; end

      # Generate a diagram from a Mermaid definition file
      #
      # @param input [String] Path to input .mmd file
      # @param output [String] Path to output file (SVG, PNG, or PDF)
      # @param theme [String, nil] Theme to use (default, dark, forest, neutral)
      # @param background [String, nil] Background color or 'transparent'
      # @param config [String, nil] Path to config file
      # @return [Boolean] true if successful
      def self.generate(input:, output:, theme: nil, background: nil, config: nil)
        runner = Runner.new(
          input: input,
          output: output,
          theme: theme,
          background: background,
          config: config
        )
        runner.execute
      end

      # Check if mermaid-cli (mmdc) is installed
      #
      # @return [Boolean] true if mmdc is available
      def self.installed?
        Installer.mmdc_available?
      end

      # Get installation guide
      #
      # @return [String] Installation instructions
      def self.installation_guide
        Installer.installation_guide
      end
    end
  end
end
