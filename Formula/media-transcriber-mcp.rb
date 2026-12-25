class MediaTranscriberMcp < Formula
  desc "MCP server for transcribing local video and audio files using Whisper"
  homepage "https://github.com/raultov/media-transcriber-mcp"
  version "0.13.1"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-mcp-0.13.1"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "06e027b405648355908004cbcf931d37fe3bd5041bd7f6ddb2d3de1e9147c452"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b39ef0ad330747e38fce03a3bb2a024898f7707ff77800a7e2c926e728958748"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.1/media-transcriber-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "832c15824412d9d005b79c631a1e67168e9dbdfaa3e5b5a68443b88c27492a6f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.1/media-transcriber-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "ec01877a40f237b65b6e673ddeb88bc87efc446e900b21a3511f018a988623b2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.1/media-transcriber-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e4fc9cea42015d8e105a1830d906852808f9f8ffd5940ca93c318831c8960abd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.1/media-transcriber-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a851f5bf6eaf3cbefd114eb0303bc6d13a93ce5988e63b5bf7fbac231e5ef85e"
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
