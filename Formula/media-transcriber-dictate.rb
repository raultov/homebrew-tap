class MediaTranscriberDictate < Formula
  desc "Local dictation for terminal coding agents: speech to text on this machine with media-transcriber-core, never sent anywhere"
  homepage "https://github.com/raultov/media-transcriber-dictate#readme"
  version "0.6.3"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/media-transcriber-dictate-0.6.3"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "34649191e8794a703cc945a0fc2ef64d5b21ad2471933bb91b93ff95a5b86474"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e7c1f2bfca528da87ed9fe444bb086e068070f1d43790dd6bb60d9075efd7aa2"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.3/media-transcriber-dictate-aarch64-apple-darwin.tar.xz"
      sha256 "e55bd577735c058d10f3b3fd6651eef8f96623a5d6636a9661ee264f43cd7795"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.3/media-transcriber-dictate-x86_64-apple-darwin.tar.xz"
      sha256 "724abb5396ccdb89373b3ee06f11794345bbe965a0e491367eebfac7185f8d95"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.3/media-transcriber-dictate-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "900b1548fe23c45de6436b4e6e26f7f3682fc15dbfc5bb921f5244c912aef7fe"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/media-transcriber-dictate/releases/download/v0.6.3/media-transcriber-dictate-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "809f36c20ce68dc6a072607b0933a1012dbccb449129f987a72061150a739a46"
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
