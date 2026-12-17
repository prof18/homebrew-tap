# Rendered by script/release.sh, which fills in the url and sha256.
class Sigillum < Formula
  desc "Makes coding agents show visual proof of UI work, in the chat or on Telegram"
  homepage "https://github.com/prof18/sigillum"
  url "https://github.com/prof18/sigillum/releases/download/v0.3.1/sigillum-0.3.1-darwin-universal.tar.gz"
  sha256 "dfad13bb994127200b696729d602783ec197d08734ce8b0988bb327ab8e060bd"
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
