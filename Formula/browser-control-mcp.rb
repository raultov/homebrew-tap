class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.19.1"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.19.1"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "b5d366ec7c00b419b553ca5bde91b1dbcfcc7f8e44f003975d1295a203e0c33b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "410cb8f612fd5154a3f21dff64d6d9c3b85cc129f688bc464802baaec7c3d551"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.1/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "78095c694df0ef19cc435a31d1ee1f9997aa0c733f55a9b3323297db9219bdf7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.1/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "fbe06d60aa4f34cc5bcbf19797ab96818bd41a795658d9206ec9c3c12562e543"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.1/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ff435235f77fe7b6dc9d74b37ab44bcc3651b49a6d773e3327a0de6e77a4aabc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.1/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "04b108b26d6b8b3e28a6388ea920b3c0626bcd5dd8a44c43ded42f21b9f54180"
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
