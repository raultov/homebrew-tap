class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.9.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.9.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a6e1925fd2c693aa128f9ee7ed6835034d5a21149c4671547bc292e9fcdfd410"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a36d900013400815f051c53e6892150d911a6950928cc80e6b147de7e897c85d"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.9.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "615505916879d04a2e408a9c8e658201ced0090b7546ebeaf160e9961b554136"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.9.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "86b5a41fe1b9913c852495954861045c3131399e10efe8fef034e9c65f47005b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.9.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fe7221e9034446b96382a882b294673bbe43bbc1e8383353051f38d9c1cbf3c7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.9.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bb679f01ad5ab49b37d4c055eb7aefe81830e8563b2751167833cfc3ba17f5d9"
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
