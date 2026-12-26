class MediaTranscriberDictate < Formula
  desc "Local dictation for terminal coding agents: speech to text on this machine with media-transcriber-core, never sent anywhere"
  homepage "https://github.com/raultov/media-transcriber-dictate#readme"
  version "0.3.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-dictate-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "f74b2177921bf4e80461f9bc9d8299b755349a7528087b95d109d392357d6499"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c15858e484e039ba90769b75195e7b6233426737d0ebc6ea228a74119a002563"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.3.0/media-transcriber-dictate-aarch64-apple-darwin.tar.xz"
      sha256 "a896a2870cd26e17b30fd8ac3020dbc1884264d54931eed59a3b73182e1b0e02"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.3.0/media-transcriber-dictate-x86_64-apple-darwin.tar.xz"
      sha256 "315ba0958979616f41eb9b78efec4290a8986bce57b25fae7d3264a046d50aaa"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.3.0/media-transcriber-dictate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5bb7f4a451e5ef54ff974f19da82891e54926bf6bf33782fd2cd8642b12fe1a8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.3.0/media-transcriber-dictate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "351950c5bfa95ec28b1556279e2ea096d7e7413ebcb6783c60f51d4e77211bde"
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
