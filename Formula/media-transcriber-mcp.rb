class MediaTranscriberMcp < Formula
  desc "MCP server for transcribing local video and audio files using Whisper"
  homepage "https://github.com/raultov/media-transcriber-mcp"
  version "0.13.4"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-mcp-0.13.4"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "5e4fb3fbe54d53b5a764fdb5b55ec2097433db1f0209c3b07dfae24fad4a8c8d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c28e58ef141b37d9ed0551ee69bb68ef52d3fc823e39f005f4debee46781f963"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.4/media-transcriber-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "94112997ff94c5b9d933cf98f0aca36124a7fcc263eb1d70d549ea0b89237779"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.4/media-transcriber-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "2f17cf57a8bcae46f7e1a15b12f292aa78f7d0a6a34831b8504b4ea1f7ca6e37"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.4/media-transcriber-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "58057ad46ff8898a2c9648e8d876257e09eae8fd4968fbd421ef503c2b939ed7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.4/media-transcriber-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c4b03eb90b9d9dd943efe37e024c5f56073169d799a27d68a8400415c5d3210f"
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
