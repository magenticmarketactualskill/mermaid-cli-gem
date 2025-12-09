# frozen_string_literal: true

RSpec.describe Mermaid::Cli::Gem::Installer do
  describe ".mmdc_available?" do
    it "returns true when mmdc is in PATH" do
      allow(described_class).to receive(:system).with("which mmdc > /dev/null 2>&1").and_return(true)
      expect(described_class.mmdc_available?).to be true
    end

    it "returns false when mmdc is not in PATH" do
      allow(described_class).to receive(:system).with("which mmdc > /dev/null 2>&1").and_return(false)
      expect(described_class.mmdc_available?).to be false
    end
  end

  describe ".node_available?" do
    it "returns true when node is in PATH" do
      allow(described_class).to receive(:system).with("which node > /dev/null 2>&1").and_return(true)
      expect(described_class.node_available?).to be true
    end
  end

  describe ".npm_available?" do
    it "returns true when npm is in PATH" do
      allow(described_class).to receive(:system).with("which npm > /dev/null 2>&1").and_return(true)
      expect(described_class.npm_available?).to be true
    end
  end

  describe ".docker_available?" do
    it "returns true when docker is in PATH" do
      allow(described_class).to receive(:system).with("which docker > /dev/null 2>&1").and_return(true)
      expect(described_class.docker_available?).to be true
    end
  end

  describe ".installation_status" do
    it "returns hash with status of all tools" do
      status = described_class.installation_status
      expect(status).to have_key(:mmdc)
      expect(status).to have_key(:node)
      expect(status).to have_key(:npm)
      expect(status).to have_key(:docker)
    end
  end

  describe ".installation_guide" do
    it "returns npm guide when npm is available" do
      allow(described_class).to receive(:npm_available?).and_return(true)
      guide = described_class.installation_guide
      expect(guide).to include("npm install")
    end

    it "returns docker guide when only docker is available" do
      allow(described_class).to receive(:npm_available?).and_return(false)
      allow(described_class).to receive(:docker_available?).and_return(true)
      guide = described_class.installation_guide
      expect(guide).to include("docker pull")
    end

    it "returns general guide when neither npm nor docker is available" do
      allow(described_class).to receive(:npm_available?).and_return(false)
      allow(described_class).to receive(:docker_available?).and_return(false)
      guide = described_class.installation_guide
      expect(guide).to include("Installation options")
    end
  end
end
