class MediaTranscriberDictate < Formula
  desc "Local dictation for terminal coding agents: speech to text on this machine with media-transcriber-core, never sent anywhere"
  homepage "https://github.com/raultov/media-transcriber-dictate#readme"
  version "0.6.2"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-dictate-0.6.2"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "b1642ee822349dcec7b4c65655eaf53b462235a4c9bd84412c0987c910a5a67f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d9f5f052138e92395a7cd48fb7a27282d0aed5104bc0c71d1d8c43630ce40c84"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.2/media-transcriber-dictate-aarch64-apple-darwin.tar.xz"
      sha256 "4bd0871a8f6de166724694cb0f30eb2e8be989f84dfb416ba27bbdb55a6cc300"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.2/media-transcriber-dictate-x86_64-apple-darwin.tar.xz"
      sha256 "3bd30e6fa74c40c85437dc166c64e459b2a3aae1d64f19fb2d68c976219e4de1"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.2/media-transcriber-dictate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "37f5ca4109e2e79612206a965f2ed4ca55005e63e0b9662cb0da17de9dc3e637"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.2/media-transcriber-dictate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "788655b67cb6c211a746a5c0357f6ca1065732387d4f3c51bda43168eb11f919"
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
      bin.install "media-dictate"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "media-dictate"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "media-dictate"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "media-dictate"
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
