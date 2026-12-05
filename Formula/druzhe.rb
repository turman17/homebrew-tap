class Druzhe < Formula
  desc "AI browser agent for your own Chrome that asks before anything is sent"
  homepage "https://turman17.github.io/Druzhe-website/"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.0/bagent-aarch64-apple-darwin.tar.xz"
      sha256 "861363670d5ed4ab24ae627a9fbc67a6a61db38f52c5befa0d449e5a8f19e28d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.0/bagent-x86_64-apple-darwin.tar.xz"
      sha256 "228da0ed2c258efc8b055c6e7e599bdecd032c0970bb3cc2398b0ed7c8c89839"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.0/bagent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0949fbeaab38f08bf8e1b826f2e3f59248c607875043fbaee05207c04951e497"
    end
    if Hardware::CPU.intel?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.0/bagent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d074537f15c13689025b5358c3cd2ee02d04c1f1f5589c1394df23cbf72bc750"
    end
  end
  license "Apache-2.0"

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
      bin.install "druzhe"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "druzhe"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "druzhe"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "druzhe"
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
