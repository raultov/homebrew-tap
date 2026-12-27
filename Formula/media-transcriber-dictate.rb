class MediaTranscriberDictate < Formula
  desc "Local dictation for terminal coding agents: speech to text on this machine with media-transcriber-core, never sent anywhere"
  homepage "https://github.com/raultov/media-transcriber-dictate#readme"
  version "0.4.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-dictate-0.4.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "0d7f870e374c95dd28b5abecb61cbd6ad6254456eb2d926cad8733ee8cef9b9a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "db58db24491c7c0fe282c889c8aceb0a44303e40d05cd1e38d6bace108a69ae5"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.4.0/media-transcriber-dictate-aarch64-apple-darwin.tar.xz"
      sha256 "c0b000118f6d1a24a6b1351d028f07578c7db6b3fff898e5c16b0eb8199f8e37"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.4.0/media-transcriber-dictate-x86_64-apple-darwin.tar.xz"
      sha256 "0a8d78efee34b6bdd4aac358ad778907f0c398dc9c9c575b85114cb400302c9d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.4.0/media-transcriber-dictate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "fbe5a7c567ea60024891785d290ad34bf272522938448bda851b557246fc6c22"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.4.0/media-transcriber-dictate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fe7cf41d5b2e66552775013a00a8c672a36430398aed22e86937af52f9c4e088"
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
