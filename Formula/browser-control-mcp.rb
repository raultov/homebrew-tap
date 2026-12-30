class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://browsercontrol.dev"
  version "1.21.2"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.21.2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "8081a401852dc3e8255e3565aa52ac020663133db6b06773f0949943db601604"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ebe736d6ee4c0c563dba23ed9eb45cef6a7a9b8451d7cebcf6af617507acb8f2"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.2/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "a71ce4b2159056568eeaa8849677b6c59603b449c71e3edf352f69e6c7fd1e52"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.2/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "2c8347171aa9722b868e8b5f6a2d6b340c9513367a9419780082442058b1b067"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.2/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a4b9456fb84a31e0a13813e8d2eb50a878eda49170bc53189c6650d3644e72e9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.2/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "86335443514d586161ca01064d36a2425abf6db11310110abc906a5cdac15062"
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
