class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.13.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.13.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "bdecac09d655592cb941783f6d4f3e135de8e959bebdeb7097012e70c175051d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1e86269530716bfe857a03606eac3d30632ae005254147f22a2c0e0e9a6dd9aa"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.13.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "6abcc8bcfbd5e160950ec9e37f27f6b99ce2ec1a828f0dc1ca054cd68b80d3df"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.13.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "2781c11ae9b9e7b6bbb55baf0505a0c21ac49743c0ee2152226b3121ec9ff19a"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.13.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6fda35957f4cd239506db11905906e3494a695fb9f13ec921eb682b33a94237e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.13.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7f0a072b8a5b5db4e297a7bd4cb597f6b2785fcfdbb00163bdbfe5b22c5699ba"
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
