class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://browsercontrol.dev"
  version "1.21.3"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.21.3"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "3632447cd39c17708a7abc9b956a477fdacfc957636d7cb0b22f39dc89444c53"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "0bd5b1f0a61308859fc65b58d60d03fe6cce70cf8b01a47f518510b469f0adbb"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.3/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "7763a4ca6d4ff86b288f48856a4196a2283d1ff94f7b0af8fce963ea9f50cd64"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.3/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "60eda593b5d5ebf7004a7a6d228a755f0c60ae6a5752e7e9578d6b00de779e7f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.3/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ce735f7e21bc9c2a65a6c4d683711b1419ff119187b6e0ea93dad5d3f1373ede"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.3/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a484558add4cbd429f24cf7879933bb8ac299421e6af8a53c8a330a3333e76f0"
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
