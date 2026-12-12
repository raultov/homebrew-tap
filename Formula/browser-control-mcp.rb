class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.8.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.8.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "64695c356480592b483de0f92b7149c7010be9ecb6bd18eff238e1099a670d2b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "4f9b7079947c215e3f4085876ce12db4129943f64e1905c04acc75d93340b10f"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.8.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "c6778739cff0837c9e1e9005cd6f032c2d96d75e9afd22b6701afa04b4cb6f35"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.8.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "96737e2f29ea6b87d9c661d73383d348f393428bccf9d553203d29cde2813f3e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.8.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6207f8157f09a701bee73ee628f6fd4a9ac76b672600095ea1dc63f5bf3f8da2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.8.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a8b75d9ddb09b34dbb483f1c55ab8cb170a43dc78433e17a595e8bedea88f004"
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
