class MediaTranscriberMcp < Formula
  desc "MCP server for transcribing local video and audio files using Whisper"
  homepage "https://github.com/raultov/media-transcriber-mcp"
  version "0.13.5"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-mcp-0.13.5"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "c015c92339bc20f3566276dc699e1a719d843dacea63ebeaad3a0a76f42edc40"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f02168f8df09afc1310e52cea7e878bdc1771ffabaaa6e653519bba1f69efae2"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.5/media-transcriber-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "2270b586fc99daeb37bec213ac89737b79454e5602ea31d671cbd092a5c2f08f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.5/media-transcriber-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "2e2f7e21b85ac1cfef00cf76539c2392f15637d6e174be926121b8deea249310"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.5/media-transcriber-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1772beaf68c68ec5134e60030fdcfc218fa873acf3754cda3268e9287264afb5"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.5/media-transcriber-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f03b870f62f8e697f4c06f7779e1b33ceb18ad863de64672f3fb71468f40d15a"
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
