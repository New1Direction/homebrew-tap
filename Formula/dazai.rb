class Dazai < Formula
  desc "dazai Phase 2 CLI — hardened dead-man's-switch daemon"
  homepage "https://new1direction.github.io/ningen-shikkaku/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/New1Direction/ningen-shikkaku/releases/download/v0.2.0/dazai-aarch64-apple-darwin.tar.xz"
      sha256 "659221b6f8410c7fe11486f92447f36fc21a45f0da41206ea40dc1b99e56da4c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/New1Direction/ningen-shikkaku/releases/download/v0.2.0/dazai-x86_64-apple-darwin.tar.xz"
      sha256 "a1ee6c9fb3fbcb6851606eb8e23dc489acc6dbc33b4bd15b12b560eac7a5f628"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/New1Direction/ningen-shikkaku/releases/download/v0.2.0/dazai-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2fcdfd0fbeb084ae62f007dcb6c77e9e70e713a3f93c7f5a6a60bb2ec960ef29"
    end
    if Hardware::CPU.intel?
      url "https://github.com/New1Direction/ningen-shikkaku/releases/download/v0.2.0/dazai-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "562ca5ccc60c57f0a083ea5b509281dc48835147b53b3999b582c8fd7270641a"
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
      bin.install "dazai"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "dazai"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "dazai"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "dazai"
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
