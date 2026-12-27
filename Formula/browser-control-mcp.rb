class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://browsercontrol.dev"
  version "1.20.2"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.20.2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "a6288b15e9dc09468849dd0be7199a71f03e37c9d679e84c254b132ab7f36750"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ef4a35ed74f9c29ffc715321039228fcd22181979cfaa0a8fbfc1eac662cf88d"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.2/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "e8aa0b90ab7ac1d543feac44f2ec3cabfffe8ed512141ea8b7c02d11764f970a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.2/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "3f0f0af98622077afdaacd6474e536b06b63a1e0d6b6061d84fe0aaa7a826266"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.2/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "74c534d5e21669a4b387343cd90a38fa1696376d4589e9c275e36b5219fa3ed8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.20.2/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c7e96494e6767b0e342527ec34c5bfa0e856e3f1f1b375b1389cae68d45fe189"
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
