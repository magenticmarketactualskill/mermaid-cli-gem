# frozen_string_literal: true

require "thor"

module Mermaid
  module Cli
    module Gem
      # Thor-based command-line interface
      class CLI < Thor
        def self.exit_on_failure?
          true
        end

        desc "generate", "Generate a diagram from a Mermaid definition file"
        method_option :input, aliases: "-i", required: true, desc: "Input .mmd file"
        method_option :output, aliases: "-o", required: true, desc: "Output file (SVG, PNG, or PDF)"
        method_option :theme, aliases: "-t", desc: "Theme (default, dark, forest, neutral)"
        method_option :background, aliases: "-b", desc: "Background color or 'transparent'"
        method_option :config, aliases: "-c", desc: "Path to config file"
        def generate
          Gem.generate(
            input: options[:input],
            output: options[:output],
            theme: options[:theme],
            background: options[:background],
            config: options[:config]
          )
          puts "✓ Diagram generated: #{options[:output]}"
        rescue MmdcNotFoundError => e
          puts "✗ Error: #{e.message}"
          exit 1
        rescue InvalidInputError => e
          puts "✗ Error: #{e.message}"
          exit 1
        rescue Error => e
          puts "✗ Error: #{e.message}"
          exit 1
        end

        desc "doctor", "Check mermaid-cli installation status"
        def doctor
          status = Installer.installation_status
          
          puts "Checking mermaid-cli installation..."
          puts ""
          puts "Status:"
          puts "  mmdc:   #{status_icon(status[:mmdc])} #{status[:mmdc] ? 'Installed' : 'Not found'}"
          puts "  Node.js: #{status_icon(status[:node])} #{status[:node] ? 'Installed' : 'Not found'}"
          puts "  npm:    #{status_icon(status[:npm])} #{status[:npm] ? 'Installed' : 'Not found'}"
          puts "  Docker: #{status_icon(status[:docker])} #{status[:docker] ? 'Installed' : 'Not found'}"
          puts ""

          if status[:mmdc]
            puts "✓ mermaid-cli is installed and ready to use!"
          else
            puts "✗ mermaid-cli is not installed."
            puts ""
            puts Installer.installation_guide
          end
        end

        desc "version", "Show version information"
        def version
          puts "mermaid-cli-gem version #{VERSION}"
          
          if Installer.mmdc_available?
            mmdc_version = `mmdc --version`.strip
            puts "mermaid-cli (mmdc) version #{mmdc_version}"
          else
            puts "mermaid-cli (mmdc) is not installed"
          end
        end

        private

        def status_icon(status)
          status ? "✓" : "✗"
        end
      end
    end
  end
end
