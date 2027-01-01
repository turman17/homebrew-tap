# Written by scripts/release.sh in the zoshyt repository. Change the template there.
class Zoshyt < Formula
  desc "Terminal pane that shows what your coding agent makes"
  homepage "https://github.com/turman17/zoshyt"
  url "https://github.com/turman17/zoshyt/releases/download/v0.1.5/zoshyt-0.1.5.tar.gz"
  sha256 "92061b9f63847b9a1a70883b39a6d073f47e05f5199fe898b6f491caac12d7b3"
  license "MIT"

  depends_on "uv" => :build
  depends_on "python@3.13"

  def install
    python = formula_opt_bin("python@3.13")/"python3.13"
    uv = formula_opt_bin("uv")/"uv"
    system uv, "venv", "--python", python, libexec
    pip = [uv, "pip", "install", "--python", libexec/"bin/python", "--link-mode", "copy"]
    # The versions the tests ran with, checked by hash.
    system(*pip, "--require-hashes", "--only-binary", ":all:", "-r", "requirements.lock")
    system(*pip, "--no-deps", buildpath)
    bin.install_symlink libexec/"bin/zoshyt"
  end

  def caveats
    <<~EOS
      Open a pane beside your coding agent, in your project:
        zoshyt watch
      Pictures need a terminal with the Kitty graphics protocol, such as Ghostty, kitty or WezTerm.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zoshyt --version")
    pipe_output("#{bin}/zoshyt add #{testpath}/nb.ipynb", "1 + 1", 0)
    assert_match "1 + 1", shell_output("#{bin}/zoshyt show #{testpath}/nb.ipynb")
  end
end
