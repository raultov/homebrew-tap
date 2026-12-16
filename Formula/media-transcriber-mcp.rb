class MediaTranscriberMcp < Formula
  desc "MCP server for transcribing local video and audio files using Whisper"
  homepage "https://github.com/raultov/media-transcriber-mcp"
  version "0.12.2"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-mcp-0.12.2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "0f482b4e648d6da3570783a20445e577c0f0461a648a8c424a089b3ed1e7e231"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3e8e5742a4c5c8953c06c5da7f971107c3b035d711d5d13c5eaa77b25486a002"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.12.2/media-transcriber-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "34ed077e8120086a3763ade82479118741cfc2a0fb4cc0d10f95d283f24e65fa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.12.2/media-transcriber-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "d207df1e600cc2a42f4905eca60d0d908f5982cd51a3363633fa007442270216"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.12.2/media-transcriber-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "095e16f0d47d9a22e5e0274542970a69ff50c79b6beb55c00718cef2d916caff"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.12.2/media-transcriber-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d5e4bd256ce6af9c8194299ace288639ddc2f8daa020a739c6d456693e98ccee"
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
