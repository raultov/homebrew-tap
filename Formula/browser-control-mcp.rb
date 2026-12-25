class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.19.2"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.19.2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "2bb40e2c1088ea2922cb41b3165e8d0c005d06316dded0f9509b3e2854b02426"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5cebfbdd87a405f792b91aa9ee8caac4fae9487f85901ca180add06bf435b236"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.2/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "6c9f390143512ee3912a25f8c8f647789f4830124c0823f5009ea20e2281cb2f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.2/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "1c8f73932d35e2d0cfbe3ac9d3a28c6eb11cbbc68240db46f4bf3f0b850ed86b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.2/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d97ecf340d5813422aa54b912e3a96a26d42bf4c5b46efbb3578aeed56a82ed7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.19.2/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1349001b54bb91e019fd4b92880332ee653f1454097d0dd69f00622e3e629f04"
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
