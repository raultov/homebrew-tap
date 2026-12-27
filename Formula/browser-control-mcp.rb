class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://browsercontrol.dev"
  version "1.20.1"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.20.1"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "af0b2c149bcc8fe4109347a426a9002e8099229c7d5549437ce52044fe2f70b2"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9725758d29756b081d7e3de682f812e8f9f57345ff772579b2e21cf3af175607"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.1/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "2c70bc5fd4bd7c23ff39ea1ffd8201afdcf64a6a4fc1e42c8232ecd66dfc9b19"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.1/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "c32649189d36907052e15897dc9b7561209532b30ef00d6a8a43d13978fa88a5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.1/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c53162e2eccdfd8516a40c7b68823a799a0f0f15390ca19d476ba91ad8933cc3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.1/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "79d9d23ac666d75e6813a5a5918f8feb3eb84bc4092f2e35e198a0e09cab4685"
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
