class MediaTranscriberMcp < Formula
  desc "MCP server for transcribing local video and audio files using Whisper"
  homepage "https://github.com/raultov/media-transcriber-mcp"
  version "0.13.2"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-mcp-0.13.2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "ce47ac1e43fffbb91884c7dabb48abb9cb37687847d31448c92d4dde5fa797b9"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d6da0cf6011684eb482e912eb6b25efe7791ab050c179f8f377615f28ee3f092"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.2/media-transcriber-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "88876783e5b62a8173383d415ac26b9cbb0b2ac228ac746d7cabed244b576119"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.2/media-transcriber-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "3c0feb31be1e8b203adb8f0cd9b21846d8e38f86e38492a9f2ee6363e5cfbd27"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.2/media-transcriber-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e6280ebf664758bd22d82ae307e3f3207cefd4f8ebfeb4e61bbadc03f9f1243b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-mcp/releases/download/v0.13.2/media-transcriber-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3b462b5ff6e2556d65bd899195ec2870ad2164083de6b685bc0b36ae68a485d7"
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
