class MediaTranscriberDictate < Formula
  desc "Local dictation for terminal coding agents: speech to text on this machine with media-transcriber-core, never sent anywhere"
  homepage "https://github.com/raultov/media-transcriber-dictate#readme"
  version "0.5.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-dictate-0.5.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "c07c7747f0785dd9e370da4a0cd61a7b48e4017311446b87f3a70e1956f31c47"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "589f41d81af56e94a1e31878f4fbd670ec5c5369ae2904f15409b37bcd7f7af4"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.5.0/media-transcriber-dictate-aarch64-apple-darwin.tar.xz"
      sha256 "8d0f8137b98e28928f14812edbe3073ec1bba3c6ea5d2352726f1575e3dfe091"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.5.0/media-transcriber-dictate-x86_64-apple-darwin.tar.xz"
      sha256 "d4f75a8629952f07ae14892717418ee3402b43482aad87a7dfbc41cffc69a148"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.5.0/media-transcriber-dictate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "971dcc434765d789ca26e6693d237ad2390bac0634cea5b77665e0a7e308ba7d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.5.0/media-transcriber-dictate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ae6135e5a05d0f7040cf85db16d0e9a7aeaefb4f9295e28d3b9b2b9fc3b04513"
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
