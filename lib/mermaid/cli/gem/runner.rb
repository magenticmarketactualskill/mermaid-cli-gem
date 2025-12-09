# frozen_string_literal: true

require "open3"

module Mermaid
  module Cli
    module Gem
      # Handles execution of mmdc commands
      class Runner
        attr_reader :input, :output, :theme, :background, :config

        def initialize(input:, output:, theme: nil, background: nil, config: nil)
          @input = input
          @output = output
          @theme = theme
          @background = background
          @config = config
        end

        # Execute the mmdc command
        #
        # @return [Boolean] true if successful
        # @raise [MmdcNotFoundError] if mmdc is not installed
        # @raise [InvalidInputError] if input file doesn't exist
        # @raise [Error] if command execution fails
        def execute
          validate_input!
          check_mmdc_installed!

          stdout, stderr, status = Open3.capture3(build_command)

          unless status.success?
            raise Error, "mmdc command failed: #{stderr}"
          end

          true
        end

        private

        def validate_input!
          unless File.exist?(input)
            raise InvalidInputError, "Input file not found: #{input}"
          end
        end

        def check_mmdc_installed!
          unless Installer.mmdc_available?
            raise MmdcNotFoundError, "mmdc is not installed. #{Installer.installation_guide}"
          end
        end

        def build_command
          cmd = ["mmdc", "-i", input, "-o", output]
          cmd += ["-t", theme] if theme
          cmd += ["-b", background] if background
          cmd += ["-c", config] if config
          cmd.join(" ")
        end
      end
    end
  end
end
