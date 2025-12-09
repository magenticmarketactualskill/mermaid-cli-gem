# frozen_string_literal: true

RSpec.describe Mermaid::Cli::Gem::Runner do
  let(:input) { "test.mmd" }
  let(:output) { "test.svg" }
  let(:runner) { described_class.new(input: input, output: output) }

  describe "#initialize" do
    it "sets input and output" do
      expect(runner.input).to eq(input)
      expect(runner.output).to eq(output)
    end

    it "accepts optional theme" do
      runner = described_class.new(input: input, output: output, theme: "dark")
      expect(runner.theme).to eq("dark")
    end

    it "accepts optional background" do
      runner = described_class.new(input: input, output: output, background: "transparent")
      expect(runner.background).to eq("transparent")
    end
  end

  describe "#execute" do
    context "when input file doesn't exist" do
      it "raises InvalidInputError" do
        expect { runner.execute }.to raise_error(Mermaid::Cli::Gem::InvalidInputError)
      end
    end

    context "when mmdc is not installed" do
      before do
        allow(File).to receive(:exist?).with(input).and_return(true)
        allow(Mermaid::Cli::Gem::Installer).to receive(:mmdc_available?).and_return(false)
      end

      it "raises MmdcNotFoundError" do
        expect { runner.execute }.to raise_error(Mermaid::Cli::Gem::MmdcNotFoundError)
      end
    end

    context "when mmdc is installed and input exists" do
      before do
        allow(File).to receive(:exist?).with(input).and_return(true)
        allow(Mermaid::Cli::Gem::Installer).to receive(:mmdc_available?).and_return(true)
      end

      it "executes mmdc command successfully" do
        allow(Open3).to receive(:capture3).and_return(["", "", double(success?: true)])
        expect(runner.execute).to be true
      end

      it "raises Error when command fails" do
        allow(Open3).to receive(:capture3).and_return(["", "error message", double(success?: false)])
        expect { runner.execute }.to raise_error(Mermaid::Cli::Gem::Error)
      end
    end
  end

  describe "#build_command" do
    it "builds basic command" do
      command = runner.send(:build_command)
      expect(command).to eq("mmdc -i test.mmd -o test.svg")
    end

    it "includes theme when provided" do
      runner = described_class.new(input: input, output: output, theme: "dark")
      command = runner.send(:build_command)
      expect(command).to include("-t dark")
    end

    it "includes background when provided" do
      runner = described_class.new(input: input, output: output, background: "transparent")
      command = runner.send(:build_command)
      expect(command).to include("-b transparent")
    end
  end
end
