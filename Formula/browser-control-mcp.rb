class BrowserControlMcp < Formula
  desc "MCP server to control and debug Chrome and Firefox, with JavaScript breakpoints"
  homepage "https://github.com/raultov/browser-control-mcp"
  version "1.14.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/browser-control-mcp-1.14.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "d688db60d63a23d8a30896d0468c6493c4334f026e77639240457d82c8f5ed61"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ee645ef27ffcc60f74504f6fc2db24330ad3fed029b4e2c6ee39636e923081eb"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.14.0/browser-control-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "b7cb46e250e09b688be391120acd3c693ae4fbb7e3da706203933bc9d191b666"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.14.0/browser-control-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "2e40e323f2737eebab5b0755711dc787976a28e426d4023583908dcff60ce16d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.14.0/browser-control-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "8d4377cde05bd9ddcaff40aae47da37e296cdf789de441ad0b3c8f4d7ad4c41d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/browser-control-mcp/releases/download/v1.14.0/browser-control-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "48f171f155e31d93fa6eaa0d0d16c34ac8be7506a2b3c67d6a73013e53513fc9"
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
