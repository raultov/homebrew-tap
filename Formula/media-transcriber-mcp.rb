class MediaTranscriberMcp < Formula
  desc "MCP server for transcribing local video and audio files using Whisper"
  homepage "https://github.com/raultov/media-transcriber-mcp"
  version "0.13.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-mcp-0.13.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "b912404a649ba7ef69490cdc67350966b6eb2135582413df7d37da479dd3ab36"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ebf1513c0a61d575770ed726ca8f2af8dee723fd7a52b674aad44c06bc3b4dfc"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.0/media-transcriber-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "a78043466d4b2681964e80e28bf9f8dba16f16bcab887039704fb627f816e04b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.0/media-transcriber-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "6d7e41a34dd73895f13024535c4324dcd7323aec8afe2733a0facf1d3c987413"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.0/media-transcriber-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c44b920ac7276f3806e9e54c05c4518c27c257f40e635fa98e28493945195c9b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.0/media-transcriber-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "853fec72d6820a18420dabbb406f5fe2cddaa65ba3a996056a641b98862b7f1e"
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
