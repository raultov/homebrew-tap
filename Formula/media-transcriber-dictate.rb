class MediaTranscriberDictate < Formula
  desc "Local dictation for terminal coding agents: speech to text on this machine with media-transcriber-core, never sent anywhere"
  homepage "https://github.com/raultov/media-transcriber-dictate#readme"
  version "0.6.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.0/media-transcriber-dictate-aarch64-apple-darwin.tar.xz"
      sha256 "6a29dea1c44a0c556219dd3f2df433b1d5c2e9eeec0bd9d566e466205bcafea2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.0/media-transcriber-dictate-x86_64-apple-darwin.tar.xz"
      sha256 "cbeeacbe859a2f4bd138b00e9dde554bcf2abc5dddeb6b47e4f471a59b03be8f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.0/media-transcriber-dictate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2a92e8dac34b3d86fc2a239b1d009de721d67c5a15f1a53e2d2dc23b1b3099f4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.0/media-transcriber-dictate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "73658c02df1d615b0361a47279ca271203da80c369a4c830297a9d9fe6750d0c"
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
