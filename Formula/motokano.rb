class Motokano < Formula
  desc "Self-immolating MCP server: serve N tool calls, then wipe state and exit"
  homepage "https://new1direction.github.io/ningen-shikkaku/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/New1Direction/ningen-shikkaku/releases/download/v0.2.0/motokano-aarch64-apple-darwin.tar.xz"
      sha256 "2b275db3b86b8f46d2a9d78723e149b45d14ac8281060d65ce32814a3e252b26"
    end
    if Hardware::CPU.intel?
      url "https://github.com/New1Direction/ningen-shikkaku/releases/download/v0.2.0/motokano-x86_64-apple-darwin.tar.xz"
      sha256 "20695c7ffd43386e3238672da75a493d8815a273604304f7bf38a64197abcad6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/New1Direction/ningen-shikkaku/releases/download/v0.2.0/motokano-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "df73f80380a375c758b59096caa6edcad7f6244cfcdf12d0ccbe18af376fc015"
    end
    if Hardware::CPU.intel?
      url "https://github.com/New1Direction/ningen-shikkaku/releases/download/v0.2.0/motokano-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fd6fbae943e26ba841f2bc2735e8cf5ed8872062a328f7ad4f520b09ef8a9743"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin": {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin": {},
    "x86_64-unknown-linux-gnu": {}
  }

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
      bin.install "motokano"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "motokano"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "motokano"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "motokano"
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
