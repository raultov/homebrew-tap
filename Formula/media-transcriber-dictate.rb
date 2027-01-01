class MediaTranscriberDictate < Formula
  desc "Local dictation for terminal coding agents: speech to text on this machine with media-transcriber-core, never sent anywhere"
  homepage "https://github.com/raultov/media-transcriber-dictate#readme"
  version "0.6.4"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-dictate-0.6.4"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "af8e7cdadb0934c61e6120a8f2702fe7f0e55c7aed8f574137f600997fb6fa5f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c4b73a3ea043becb13f24114e4c0b97c471fd090b23f09940487c7e5c821c92d"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.4/media-transcriber-dictate-aarch64-apple-darwin.tar.xz"
      sha256 "1300e3b4c5eb3aa356ff119ab7eeb6d4f0713d9f5ea8b5fe133f3faf6a34189f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.4/media-transcriber-dictate-x86_64-apple-darwin.tar.xz"
      sha256 "5ebe4fd506bf4ba4c98006c15f7a30edcb3bb08213cfaf14e73c41e5d37aea4d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.4/media-transcriber-dictate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ba9bcb74eaf127ad32f1fe18e6017e69a0412e8b2dc6a3b0bdc43e56e38b131d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.4/media-transcriber-dictate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "af9135e5f25576e52d7aac5b5a6aa8f00ce032c0a68a3697c989dbc15a00ff6c"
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
