class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://browsercontrol.dev"
  version "1.22.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.22.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "f1c282040578bf8bea316f49bbd6047cc44900f4782198db93b741018a408a43"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "71fc03597c8b7310a5ee29c3eb3e42597c38505fc7f9d28d39a422b35a263750"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.22.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "360101d107a7cb62348bc9320a989864b74529b0a2f4e0d0d886bf408ad143cc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.22.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "97b6ec673f5628412689cc9915ac5ca6b6eeb6cd380f0c2d8d7ee91e4ea4cfe4"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.22.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "582d17ce8a19c2ca27a42544e0d3cff6296bc3233face4045a27f5b3ad3a43c3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.22.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bb99273d3ecc5bd161dd0bc9a22a7576247ab26f643f3c3fcaf7f3a60466f6c5"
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
