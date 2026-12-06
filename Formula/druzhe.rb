class Druzhe < Formula
  desc "AI browser agent for your own Chrome that asks before anything is sent"
  homepage "https://turman17.github.io/Druzhe-website/"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.1/bagent-aarch64-apple-darwin.tar.xz"
      sha256 "d941e65a23a1f02c96a4d6ea1d7aa9e161f90050130af808aba21d21617cfce3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.1/bagent-x86_64-apple-darwin.tar.xz"
      sha256 "1f37a3fa280d2292169fb06b80970fd777cc30b78c902b5ecc3cacabea01012d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.1/bagent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "eb37e4dee36c3fd5f59895fdd79bfbfc15c13fe37f60f26d6d61d1c46882a398"
    end
    if Hardware::CPU.intel?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.1/bagent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "96258ac9e515c044a32a7604b3bb886536e447a181be4c81c7de2e19ee1340ba"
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
