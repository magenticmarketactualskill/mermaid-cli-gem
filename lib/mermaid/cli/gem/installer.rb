# frozen_string_literal: true

module Mermaid
  module Cli
    module Gem
      # Handles installation verification and guidance
      class Installer
        # Check if mmdc is available in PATH
        #
        # @return [Boolean] true if mmdc is available
        def self.mmdc_available?
          system("which mmdc > /dev/null 2>&1")
        end

        # Check if Node.js is available
        #
        # @return [Boolean] true if node is available
        def self.node_available?
          system("which node > /dev/null 2>&1")
        end

        # Check if npm is available
        #
        # @return [Boolean] true if npm is available
        def self.npm_available?
          system("which npm > /dev/null 2>&1")
        end

        # Check if Docker is available
        #
        # @return [Boolean] true if docker is available
        def self.docker_available?
          system("which docker > /dev/null 2>&1")
        end

        # Get installation guide based on available tools
        #
        # @return [String] Installation instructions
        def self.installation_guide
          if npm_available?
            npm_installation_guide
          elsif docker_available?
            docker_installation_guide
          else
            general_installation_guide
          end
        end

        # Get detailed installation status
        #
        # @return [Hash] Status of various tools
        def self.installation_status
          {
            mmdc: mmdc_available?,
            node: node_available?,
            npm: npm_available?,
            docker: docker_available?
          }
        end

        private

        def self.npm_installation_guide
          <<~GUIDE
            mermaid-cli (mmdc) is not installed.
            
            You can install it using npm:
            
              npm install -g @mermaid-js/mermaid-cli
            
            Or locally in your project:
            
              npm install @mermaid-js/mermaid-cli
            
            For more information, visit:
            https://github.com/mermaid-js/mermaid-cli
          GUIDE
        end

        def self.docker_installation_guide
          <<~GUIDE
            mermaid-cli (mmdc) is not installed.
            
            You can use Docker to run mermaid-cli:
            
              docker pull minlag/mermaid-cli
            
            Or from GitHub Container Registry:
            
              docker pull ghcr.io/mermaid-js/mermaid-cli/mermaid-cli
            
            For more information, visit:
            https://github.com/mermaid-js/mermaid-cli
          GUIDE
        end

        def self.general_installation_guide
          <<~GUIDE
            mermaid-cli (mmdc) is not installed.
            
            Installation options:
            
            1. Using npm (requires Node.js):
               npm install -g @mermaid-js/mermaid-cli
            
            2. Using Homebrew (macOS):
               brew install mermaid-cli
            
            3. Using Docker:
               docker pull minlag/mermaid-cli
            
            For more information, visit:
            https://github.com/mermaid-js/mermaid-cli
          GUIDE
        end
      end
    end
  end
end
