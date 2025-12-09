'''
# Using with Homebrew

This guide explains how to use the `mermaid-cli-gem` with `mermaid-cli` installed via [Homebrew](https://brew.sh/) on macOS.

## Prerequisites

- **Homebrew**: Ensure you have Homebrew installed on your system.
- **Ruby**: A working Ruby environment (e.g., via `rbenv` or `asdf`).

## Step 1: Install mermaid-cli

First, install the `mermaid-cli` package using Homebrew:

```bash
brew install mermaid-cli
```

This will install `mmdc` and its dependencies, including Node.js.

**Note**: The version of `mermaid-cli` in Homebrew might not always be the latest. If you require a specific version, consider using the NPM or Docker installation methods.

## Step 2: Install the Gem

Once `mermaid-cli` is installed, you can install the `mermaid-cli-gem`:

```bash
gem install mermaid-cli-gem
```

If you are using Bundler, add it to your `Gemfile`:

```ruby
gem 'mermaid-cli-gem'
```

Then run:

```bash
bundle install
```

## Step 3: Verify the Installation

Run the `doctor` command to verify that the gem can find the `mmdc` executable:

```bash
mermaid-cli doctor
```

You should see output indicating that `mmdc` is installed:

```
Checking mermaid-cli installation...

Status:
  mmdc:   ✓ Installed
  Node.js: ✓ Installed
  npm:    ✓ Installed
  Docker: ✗ Not found

✓ mermaid-cli is installed and ready to use!
```

## Step 4: Usage

You can now use the gem to generate diagrams. The gem will automatically use the `mmdc` executable installed by Homebrew.

### Command Line

```bash
mermaid-cli generate -i path/to/input.mmd -o path/to/output.svg
```

### Ruby API

```ruby
require 'mermaid/cli/gem'

Mermaid::Cli::Gem.generate(
  input: 'path/to/input.mmd',
  output: 'path/to/output.svg'
)
```

## Troubleshooting

### `mmdc` Not Found

If the `doctor` command reports that `mmdc` is not found, ensure that Homebrew's `bin` directory is in your system's `PATH`.

1.  **Find Homebrew's prefix**:

    ```bash
    brew --prefix
    ```

2.  **Add to PATH**: Add the following to your shell profile (e.g., `~/.zshrc`, `~/.bash_profile`):

    ```bash
    export PATH="$(brew --prefix)/bin:$PATH"
    ```

3.  **Reload your shell** and try again.

### Permission Errors

If you encounter permission errors, ensure that your user has the necessary permissions to execute files in the Homebrew installation directory.
'''
