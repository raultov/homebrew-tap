class MediaTranscriberMcp < Formula
  desc "MCP server for transcribing local video and audio files using Whisper"
  homepage "https://github.com/raultov/media-transcriber-mcp"
  version "0.14.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-mcp-0.14.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "2c2a4262d8c2806fef7ec83e5f1a6adc922446bdce13a0916baf21c5c89d30d4"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c0e8ab6004b9188541d2b859740ec2db47a3c118e5d5f411bc0cfcf71904e24f"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.14.0/media-transcriber-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "0d95939774715a034b9b208511b9482fba201942f554318c46ea31de3401fce5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.14.0/media-transcriber-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "c8dd14a89560127bbc8fb153381b6a4f33a226efdaec0af06008e3e59ae05bf1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.14.0/media-transcriber-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3ee16e8b9d7b44d5df383ceebcaab76ca591ffc092370d427a0f707977a6465f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.14.0/media-transcriber-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fc4bbc5de197df6fa32ffd11d452b35bb11e92e964e438ee2d3c366ea28755a9"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "media-transcriber-mcp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "media-transcriber-mcp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "media-transcriber-mcp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "media-transcriber-mcp"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
