class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.10.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.10.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "3c97a150868618a33c59b98f51db9d5821187e8e6538b7f0d1f9158e03d3af6f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "59c6bad5b4124b1c26f14a72f57606df4f40746fcd6c51e153a7b5110aaff66d"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.10.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "1022a87b119f31e996ccbb3244fe43982f4b228565d5f661989c686dbd35b9ca"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.10.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "f08afbd47b4a63b364d727c8f55190203b82a1b3d28901707418560ef881a1eb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.10.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "227937492995bdf03d4c20a06d40a2952d0552783ced2ddaebd9a5d0e3d4a829"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.10.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "27c49469217545c52fac54d353810b8e3a05e17d23c1266fc399293491f21f58"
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
