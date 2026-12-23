class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.17.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.17.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "b4d29ac0c45e539904867462754383a35c1417b2c074518fddada828281da702"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b0a2de019571aba9b916263f2a2625c10c6a28f5cb533197dfc441e68de668af"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.17.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "06454bb6f18ae112a05be494d1879679b5efe9c5c7c5ef26f5d93d4a56771250"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.17.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "dcff9da14cf455d561c96bc0f514de6ce7393345a325713c3b4f466f0d735cd1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.17.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "23e139d0eb6430a521c27f0fbdc70706967b49e1aa9b0b50388b67ad4273e290"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.17.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fe8736b68397b88c789d0f0001b2e419114eda2a512733ba27c4061b9df2f980"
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
