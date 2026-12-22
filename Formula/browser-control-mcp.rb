class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.15.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.15.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "78c3f78a2070a5ffdcb0988b2b62043b19e189f1492b9342b5b9cf8d12470110"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8e3ff2e3f0be4bf67536c835bb28f3ee65766a0a75f39677e586f196e7275bd1"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.15.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "6870ece3158345137e7f986354ead0d4fec98731e2a302647f948097d0f234b8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.15.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "5e41d82be6ffd9f27b91c0a8de2460749795c2665e6a57eaaa7b91f4d3dba17f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.15.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "66c01d936855dbd0751d6e89cff1b1968af6c967fad242579bba1653ab576645"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.15.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c7ca848a06c0e08ecab709c8c3b52b361e89477b3faaae8f26cb5e3ef832bd10"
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
