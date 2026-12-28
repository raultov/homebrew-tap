class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://browsercontrol.dev"
  version "1.20.3"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.20.3"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "e33eadb61e07c0ddd3592f5d6e1ce65d38f6bc209b4d23ce0b94cbe3a402cbba"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8e3eaa0927fd8b64127ec46a93507ef51aacb07d13accb51c1cc630b45af368a"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.3/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "4cd4aef80217603242bafcd3600840fab75f7d31be833afacc3b4368a6dc3acc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.3/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "514610899e413a6659f9051e385fdf22cde17d307c10386d8d352d04e0f8a825"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.3/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8264b6a04dc310fac94a46bab4034611270fa5f526e07a70c339d61493a04bfe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.3/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "47809f19d27c4ae84cd1ed4838660517b45d89c1e2ada020271c3508aebf3279"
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
      bin.install "browser-control-mcp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "browser-control-mcp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "browser-control-mcp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "browser-control-mcp"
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
