# Rendered by script/release.sh, which fills in the url and sha256.
class Sigillum < Formula
  desc "Makes coding agents show visual proof of UI work, in the chat or on Telegram"
  homepage "https://github.com/prof18/sigillum"
  url "https://github.com/prof18/sigillum/releases/download/v0.5.1/sigillum-0.5.1-darwin-universal.tar.gz"
  sha256 "da50b430924fab06e9e2926efe08a370744211de5b1972ab3d57e8a3d9159e69"
  license "MIT"

  depends_on macos: :sequoia
  depends_on "ffmpeg"

  def install
    bin.install "bin/sigillum"
    # sigillum looks for the helper in ../libexec next to its real binary.
    libexec.install "libexec/SigillumCapture.app"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sigillum version")
  end
end
