class Druzhe < Formula
  desc "AI browser agent for your own Chrome that asks before anything is sent"
  homepage "https://turman17.github.io/Druzhe-website/"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.3/bagent-aarch64-apple-darwin.tar.xz"
      sha256 "04aa01caf84231002c1d59a4261232c86ba915f94d70f7674271cc1bfc433f76"
    end
    if Hardware::CPU.intel?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.3/bagent-x86_64-apple-darwin.tar.xz"
      sha256 "37d8e2d1cbdf1e59536a3a2a3e52aff9be9dff3100b1f94e58b8c5b6e7a8129c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.3/bagent-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4a3dc03a0ff3ebd035d630b22cd262a2c146e45c9f14cc9a9bf239572adb55f9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/turman17/druzhe/releases/download/v0.1.3/bagent-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ec82269d1f1e23d19bb1245d257d507c10f22762cd3877ab55bc8b7372f819a4"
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
