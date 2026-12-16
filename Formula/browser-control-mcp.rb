class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.12.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.12.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "60e157c2361ba16a92abd75d6142d78bd857e1e221f59499729b77aa27be6f57"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "67ffd8cf8c1dd8f6c6dbf5fbe2c0f21752808275ff40736e461cf8bee41cafd1"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "34fd04fab0663be7e61c05189c0fc8c2dce49191cf7b9812c03a95ba95accc5f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "b202a5eeabbc0ccf85bef48b904a29562a18cbddbc1a25cdcddc4372d524d16b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d4277d8a696b6c1d1fe39876227946a16598dc3386e2e20a54f5a001dea7808d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9ec8916a626b8abeb8fb9bfd55230f1f2c418552047a2edd59d107e4b652d049"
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
