class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://browsercontrol.dev"
  version "1.20.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.20.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "315710fbd5f93e23800ee055f65903d296c55c97436a154bb13c558e20a70e40"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bac1aa8681ca6c65a5ffde6fcf2fcb50d2640aac09f2c365941fdeb01ef6d779"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "7259d3382335bfb23ce24cf0fcb88d7eaf58b6f40b8af97882f7be4b20098537"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "cec55c0cdb879543c837161023cb0ba8c27853c1e62644aae80dd74cca6c9ef5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1573eb5c8bd74c47f4ce9cc4e085b5d302e16fe12fab60a8163e2328d9d62e95"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b8be7427576e5946e4a2b559da84ec852e7d2c3f71c7fc9cc9f6201cfe1acdf6"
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
