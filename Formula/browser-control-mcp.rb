class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.19.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.19.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "cf1148f667f9190e2e6996248c4c22329a6901c6882282f3fc617ab0d87d4bee"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f921745fe64f9ca1813410e69504c0004954ba81edbd9d0a7517ef0292a105b0"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "2b921ae83d737887f13c74a92d9941ea121757dd0c2c908f893bbdc02bf8fe73"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "0bad6f2c58661c0a324cd7b519855ac1152e16acfa24eec23936a625a985708f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3374baa76e4fd3cc4f15e31906882bb564ab345c9b15040adee80944663f38e4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bb1160e0170d6f90e00236e162a9ab2bafe1b899cf62651d4cee3fc06f600e75"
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
