
# Using with Docker

This guide explains how to use the `mermaid-cli-gem` with a Dockerized `mermaid-cli` environment.

## Prerequisites

- **Docker**: Ensure you have Docker installed and running on your system.

## Step 1: Pull the mermaid-cli Docker Image

First, pull the official `mermaid-cli` Docker image:

```bash
docker pull minlag/mermaid-cli
```

Alternatively, you can use the image from the GitHub Container Registry:

```bash
docker pull ghcr.io/mermaid-js/mermaid-cli/mermaid-cli
```

## Step 2: Set Up a Docker-based Workflow

Since the gem wraps the `mmdc` command, you need to execute the gem's commands within a script that runs inside the Docker container.

### Example `docker-compose.yml`

Create a `docker-compose.yml` file to manage the container and volumes:

```yaml
version: '3.8'

services:
  mermaid:
    image: minlag/mermaid-cli
    volumes:
      - .:/data
    working_dir: /data
```

This configuration mounts the current directory into the `/data` directory inside the container.

## Step 3: Running Commands

To run `mmdc` commands, you'll use `docker-compose run`.

### Direct `mmdc` command

```bash
docker-compose run --rm mermaid -i input.mmd -o output.svg
```

### Using the Ruby Gem with Docker

To use the Ruby gem, you'll need a Docker image that has both Ruby and `mermaid-cli` installed.

#### Example Dockerfile

Create a `Dockerfile` to build a custom image:

```Dockerfile
# Use an official Ruby image as a parent image
FROM ruby:3.3.6

# Install Node.js and npm
RUN apt-get update && \
    apt-get install -y nodejs npm

# Install mermaid-cli globally
RUN npm install -g @mermaid-js/mermaid-cli

# Install the gem
RUN gem install mermaid-cli-gem

# Set the working directory
WORKDIR /app

# Set the entrypoint
ENTRYPOINT ["mermaid-cli"]
CMD ["--help"]
```

#### Build and Run the Custom Image

1.  **Build the image**:

    ```bash
    docker build -t mermaid-gem-env .
    ```

2.  **Run commands using the custom image**:

    ```bash
    docker run --rm -v $(pwd):/app mermaid-gem-env generate -i input.mmd -o output.svg
    ```

## Volume Mounting

- **Input Files**: Ensure your input files (e.g., `.mmdc`) are in the directory you mount as a volume.
- **Output Files**: The generated diagrams will be saved to the mounted volume, making them accessible on your host machine.

## Troubleshooting

### Permission Denied

If you encounter permission errors when the container writes files to the mounted volume, you may need to adjust user permissions.

On Linux, you can run the container with the current user's ID:

```bash
docker run --rm -u $(id -u):$(id -g) -v $(pwd):/data minlag/mermaid-cli -i input.mmd
```

### File Not Found

Ensure that the paths provided to the `-i` (input) and `-o` (output) flags are relative to the working directory inside the container (e.g., `/data` or `/app`).
