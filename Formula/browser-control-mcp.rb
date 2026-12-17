class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.12.2"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.12.2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "e07f9743b28b1e2e4910ee8236cc2e062e23f58ac527d60f7bf226511eeb4002"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "926b50d3a480612327368d645458ff1acb9834352a7c020f256bd294fbfb2d96"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.2/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "26e90310858203c09360c03b3cb1abab6ec03b61c14299e491d55a8ab39bc76c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.2/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "f78e2697d24c7f911cfad8571137869326a906eaa7a360c88b144c0feedf21ce"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.2/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d0c0334be01a62065bec49bc2af9e778fa10da9c0957dd6b0ed8f79c7e96753d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.12.2/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a84a5c19fdcedb1b3775d896fa546526b5b7c895def8ce14ae73ba9874abb8a6"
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
