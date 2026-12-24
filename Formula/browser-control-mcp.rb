class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.18.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.18.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "deb1ceb758ebf379a8ffc3cadc6c9af5266ce1d59b592e283258458811bf8f95"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b51eb2b5f779c4e30d72b535d00d41725ebc85c76deee119e14db856e4a454af"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.18.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "46eb8e77a56e10129ea26322d3950f0be4351dbcd7e6a767fa48667279ee9050"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.18.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "de8e10be9deebda664fd83dcdce299aa2a464d132eff7c5f6acedd33b19cd3c8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.18.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9dc6ecae21d786644432681b4eff623b0bbf6b8c703a444a77304ffb4672f901"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.18.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c27c361a68937bb4e69791397206471699e0bcf84572e876a57cb161db5638ff"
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
