# Mermaid CLI Gem

[![Gem Version](https://badge.fury.io/rb/mermaid-cli-gem.svg)](https://badge.fury.io/rb/mermaid-cli-gem)
[![Build Status](https://github.com/example/mermaid-cli-gem/workflows/CI/badge.svg)](https://github.com/example/mermaid-cli-gem/actions)

A Ruby gem that wraps the [mermaid-cli](https://github.com/mermaid-js/mermaid-cli) (mmdc) command-line tool, providing a Ruby-friendly interface for generating diagrams from Mermaid definitions.

## Features

- **Simple Ruby API** for generating diagrams programmatically
- **Command-line interface** for easy terminal usage
- **Multiple output formats** (SVG, PNG, PDF)
- **Theme support** (default, dark, forest, neutral)
- **Installation verification** with helpful guidance
- **Comprehensive testing** with RSpec and Cucumber

## Prerequisites

This gem wraps the `mermaid-cli` tool, which must be installed separately. The gem will check for its presence and provide installation guidance if needed.

### Installing mermaid-cli

Choose one of the following methods:

#### Option 1: NPM (Recommended)

```bash
npm install -g @mermaid-js/mermaid-cli
```

#### Option 2: Homebrew (macOS)

```bash
brew install mermaid-cli
```

**Note:** Homebrew installation may not always have the latest version.

#### Option 3: Docker

```bash
docker pull minlag/mermaid-cli
# or from GitHub Container Registry
docker pull ghcr.io/mermaid-js/mermaid-cli/mermaid-cli
```

For detailed Docker usage, see [Docker Installation Guide](docs/DOCKER.md).

## Installation

Add this line to your application's Gemfile:

```ruby
gem 'mermaid-cli-gem'
```

And then execute:

```bash
bundle install
```

Or install it yourself as:

```bash
gem install mermaid-cli-gem
```

## Usage

### Command Line Interface

#### Generate a diagram

```bash
# Basic SVG generation
mermaid-cli generate -i input.mmd -o output.svg

# Generate PNG with dark theme
mermaid-cli generate -i input.mmd -o output.png -t dark

# Generate with transparent background
mermaid-cli generate -i input.mmd -o output.svg -b transparent

# Use custom config file
mermaid-cli generate -i input.mmd -o output.svg -c config.json
```

#### Check installation status

```bash
mermaid-cli doctor
```

This will check if mermaid-cli (mmdc) is installed and provide guidance if not.

#### Show version

```bash
mermaid-cli version
```

### Ruby API

```ruby
require 'mermaid/cli/gem'

# Generate a diagram
Mermaid::Cli::Gem.generate(
  input: 'diagram.mmd',
  output: 'diagram.svg',
  theme: 'dark',
  background: 'transparent'
)

# Check if mermaid-cli is installed
if Mermaid::Cli::Gem.installed?
  puts "mermaid-cli is ready!"
else
  puts Mermaid::Cli::Gem.installation_guide
end
```

## Example

Create a file `example.mmd`:

```mermaid
graph TD
    A[Start] --> B{Is it working?}
    B -->|Yes| C[Great!]
    B -->|No| D[Debug]
    D --> B
    C --> E[End]
```

Generate the diagram:

```bash
mermaid-cli generate -i example.mmd -o example.svg
```

## Deployment

### Mac Homebrew Installation

See [Homebrew Installation Guide](docs/HOMEBREW.md) for detailed instructions on installing and using this gem with Homebrew-installed mermaid-cli.

### Docker Installation

See [Docker Installation Guide](docs/DOCKER.md) for detailed instructions on using this gem with Docker.

## Development

After checking out the repo, run `bin/setup` to install dependencies. Then, run `rake spec` to run the tests. You can also run `bin/console` for an interactive prompt that will allow you to experiment.

To install this gem onto your local machine, run `bundle exec rake install`.

### Running Tests

```bash
# Run RSpec tests
bundle exec rspec

# Run Cucumber features
bundle exec cucumber

# Run all tests
bundle exec rake
```

## Contributing

Bug reports and pull requests are welcome on GitHub at https://github.com/example/mermaid-cli-gem. This project is intended to be a safe, welcoming space for collaboration, and contributors are expected to adhere to the [code of conduct](CODE_OF_CONDUCT.md).

## License

The gem is available as open source under the terms of the [MIT License](LICENSE.txt).

## Code of Conduct

Everyone interacting in the Mermaid::Cli::Gem project's codebases, issue trackers, chat rooms and mailing lists is expected to follow the [code of conduct](CODE_OF_CONDUCT.md).

## Credits

This gem wraps [mermaid-cli](https://github.com/mermaid-js/mermaid-cli), which is part of the [Mermaid](https://mermaid.js.org/) project.
