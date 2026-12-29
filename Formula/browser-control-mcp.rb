class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://browsercontrol.dev"
  version "1.21.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.21.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "4014ec355c8c18df04ed87ae7abd68a9f652efc466e6dcc4deac2a0f79dd1b97"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "32e660a91bcf78c53c8e119b6f5002656eb900f18b88da68bb6ea12759d0bb9a"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "f9bc1e34b9783f8a5f4220771b65e01dba7231e4d913f95a603320ee1b75a433"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "409de6beb041e8abe177e88d633e594277b5351c0174c273c2e8d0044aa85bf9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5881d0a4746b43b7656b1f6ec7cc567d98f545e6523c2971ab7729116eeaaac1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e40962663903bbaacac58d4590314c8d9f5d0e168780c185f14e4a438b41e9b8"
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
