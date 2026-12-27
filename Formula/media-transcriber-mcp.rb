class MediaTranscriberMcp < Formula
  desc "MCP server for transcribing local video and audio files using Whisper"
  homepage "https://github.com/raultov/media-transcriber-mcp"
  version "0.13.3"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-mcp-0.13.3"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "32b286a24e6c207fcb88456a6cf579af4c6d0ccac15223c40de5ce165e5bb8b9"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c71997b1ac9cf5b6780a0eee3e325d1c9f1617b847b2c91f3858f14812a39d65"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.3/media-transcriber-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "82b0c1e7e9d8fa3b7fb76b2b1a7eb5c212731b7db390d48dae00f6546de5837d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.3/media-transcriber-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "026de8140e8ea9325490f70e6d5cc71db8d549b66802f1b5f78abd5317321bdf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.3/media-transcriber-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7732fda7bc2e18f1defead8dcd5aef577eeaef788138cfed34926dc2db391a61"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.3/media-transcriber-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "5e4b86102983077eff558bcde52564822a05f560abf438d1a656fa665f940cd0"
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
