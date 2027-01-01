class GooglePhotosTakeoutOrganizer < Formula
  desc "A high-performance tool to organize Google Photos Takeout archives into a chronological folder structure."
  homepage "https://github.com/raultov/google-photos-takeout-organizer"
  version "0.7.0"

  bottle do
    root_url "https://github.com/raultov/homebrew-tap/releases/download/google-photos-takeout-organizer-0.7.0"
    sha256 cellar: :any_skip_relocation, arm64_linux:  "aa8a94f66e39d9a703e1aebe200d8416f98e3136b405c397144a6be1e6c73411"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1aa8f517f2eb919c44a90734c89f2b4cef23c2008f0400416a079a8681a8bdcf"
  end
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/google-photos-takeout-organizer/releases/download/v0.7.0/google-photos-takeout-organizer-aarch64-apple-darwin.tar.xz"
      sha256 "3bc17b44a19c13bf5ac4d3bfe7b8f1319891fce7909f537b314ffaaf4acdbcf4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/google-photos-takeout-organizer/releases/download/v0.7.0/google-photos-takeout-organizer-x86_64-apple-darwin.tar.xz"
      sha256 "5b2dc42a0a8b377f5727187382c62d794f48c20ce9394556f8291f8bb5a092f2"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/raultov/google-photos-takeout-organizer/releases/download/v0.7.0/google-photos-takeout-organizer-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "66a3efadbb6395e12e18e0d0c9e795fe70a1de7dd23160938bbaf30f70651af7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/raultov/google-photos-takeout-organizer/releases/download/v0.7.0/google-photos-takeout-organizer-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "88762d7f95ddf4a8bc5c2a5e50b5df9ea2a735cfcc1756db6413b8dca6074157"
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
      bin.install "google-photos-takeout-organizer"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "google-photos-takeout-organizer"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "google-photos-takeout-organizer"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "google-photos-takeout-organizer"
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
