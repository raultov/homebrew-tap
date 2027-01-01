class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://browsercontrol.dev"
  version "1.21.4"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.21.4"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "801033012141962b0a3ff79630233619137a13a609e6574ed45b3b13db9e22b5"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7aa9191e8f7cba4aba7872c0f9215d25c604b78442456818812cd7c265c7c7ce"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.4/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "3d359c0b56673724a08c8051894fe98bb9aee3b60493802150f245e4d0ae09ea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.4/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "a93b3bb0118e5da66399ececd5c3d0d7a75d7b292d6417029e81c541f279b4cd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.4/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "1be07164e53d733b02b9a7ba08c47569eab8c6c4a3f8e71c8d6a72fa643e5e22"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.21.4/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c150af801fc906f37f51784f67e1dfa45ff24b9dd8eb7ae0946319e2d9a59a5c"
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
