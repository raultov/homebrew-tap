class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://browsercontrol.dev"
  version "1.21.1"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.21.1"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "dfbbdb81421ebb768dd106372c3168ed840aed2a56a0d55f2a96c67174f76217"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c6ad545febb66e7e0a9837c4276ba236d23f395bfd24f0c6fb5820ca47745321"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.1/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "afca02aeb930f6f175004e2668ec8884816af63c5aac70310556fb6c025dbff7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.1/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "51120cc334e70454da9cf84f0ed76b54c56229329cc8ac294b5fe2a95a783ebd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.1/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "567c45a36bf058c143ea1e7de7f046945b54df9723877336f4fb70424c101549"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.1/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9397145ff8b77d510068ed067fa2a1f1078b44d8b866b6195a9a38c78eb095c5"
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
