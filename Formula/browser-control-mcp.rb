class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.12.1"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.12.1"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "7413aeed9478aad817f1a7f41dcf4536238d43960d50f7ab88b70f0805ca8e58"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9bbec8d1041e6f5b04ab667427f08badae01931747e89e684643ce422a7515e3"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.1/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "41d12786fad924197b53591f73462fb1079600bab9caf42d03756e4b28521efb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.1/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "c3b354e80c1d287ebe18b74ec253b3f6a4439e616f9e97f0877c434473b6d8bf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.1/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "600e83850f7e109464ad60e3509a63026c9d446dde7aa675a08f3774b5ccd1c4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.1/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "720817e85d8719f510e58352c261c5eb11b987870729dab9a1525355208379b9"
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
