class Druzhe < Formula
  desc "AI browser agent for your own Chrome that asks before anything is sent"
  homepage "https://turman17.github.io/Druzhe-website/"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.2/bagent-aarch64-apple-darwin.tar.xz"
      sha256 "65fe4d0b573b3b06360ff3341474b616bca24aba82c99b3ae9484bd19a06c302"
    end
    if Hardware::CPU.intel?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.2/bagent-x86_64-apple-darwin.tar.xz"
      sha256 "6c9776de5ef99c179dec3edca80de03d343612ff740caf69ce862d12e5d7e21b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.2/bagent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "7cc2fcbf9d84a9631555413af0c25e6898b2343794c092f9eb1d1e9aac5c2588"
    end
    if Hardware::CPU.intel?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.2/bagent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "fe34426985f99791fec3924469afa1e433430a06427b83822809dfb2ca412b1e"
    end
  end
  license "Apache-2.0"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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

  def caveats
    <<~EOS
      Finish setting up Druzhe:
        druzhe
      opens the dashboard and connects Claude Code, Codex, Gemini CLI and Antigravity.

      Then add the Druzhe extension to Chrome:
        https://chromewebstore.google.com/detail/oemdeijodppippofjpfebpjdbomgocln
    EOS
  end
end
