class MediaTranscriberDictate < Formula
  desc "Local dictation for terminal coding agents: speech to text on this machine with media-transcriber-core, never sent anywhere"
  homepage "https://github.com/raultov/media-transcriber-dictate#readme"
  version "0.1.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-dictate-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "9b92d82ba2838fb564a683d265eff813b2acc460a0c37ee9f4d3c0f6602c96b6"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b25f52b556555e197dbe568ee9df1fa37cd8e8f3733e10e9ade7b26a372991c3"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.1.0/media-transcriber-dictate-aarch64-apple-darwin.tar.xz"
      sha256 "606827baaec61f0c696e66b5405b4cca4fffeb58ead7c81e24322a9bc4650590"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.1.0/media-transcriber-dictate-x86_64-apple-darwin.tar.xz"
      sha256 "afe54f1bcf44b850b7207f2c553d6bf1115f45a87a270cb326789178603628ba"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.1.0/media-transcriber-dictate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f93196836f0c2792505938d6f41f0b6fedd3c33885be2bc8f3b913099b47a1d8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.1.0/media-transcriber-dictate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1119e52c373db8d8da7f8dcff14fb2277886f3d3ff65a2fa7c93519f8da54e01"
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
