class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.16.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.16.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "e7d82ac9a93cf0a885d4c4bfe1a594c9a5eb3228e49ee2244b0061393bd62a46"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c8d92c90ea187410c55fc15ea69bd9d8a0e263294c50fe5bd5261c9043b1962f"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.16.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "534eae629356697ccd405583094b456929c30c27fd4997317e65742b697b1a65"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.16.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "b3e01ececb11fdc52588eef6c313c1c9ca05517eefe1be2ea5faf23e2389067e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.16.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "29f64de6e7682b4eea3f35b1b962b09f7d9a6ea52efb110675e8d379eb3758b4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.16.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "83f0ebc5faf53a1455ff8d3d4ae6ad4bb7d8b275d48825005ddc9ea4b184cc4b"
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
