class MediaTranscriberDictate < Formula
  desc "Local dictation for terminal coding agents: speech to text on this machine with media-transcriber-core, never sent anywhere"
  homepage "https://github.com/raultov/media-transcriber-dictate#readme"
  version "0.2.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-dictate-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "60290d0d5bcccdda2dc3b579d8c8b27cf66c8ce3a6e131e0feacff9e764e7091"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9d0266563d131edb9e588c4da3330c8aaf5a8f089327012dfe2abb976359a76e"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.2.0/media-transcriber-dictate-aarch64-apple-darwin.tar.xz"
      sha256 "2ebd43248892a1fec7ae3c9d4eba79db4076e110210cb146620bd210a4c7b92a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.2.0/media-transcriber-dictate-x86_64-apple-darwin.tar.xz"
      sha256 "939ff665d20606e5cfdc0b688bf950208fb45e3e4019b45b8dc4ca2f9057ee55"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.2.0/media-transcriber-dictate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "415a98155160e4c57e8edee1af352e870dccff4d5f2c68030da5d029a1103a47"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.2.0/media-transcriber-dictate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8049c95e44a0553d7a83928b3a03a0e8f3c8a139e9847c6e7652f378fa14f8e7"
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
