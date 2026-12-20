# Rendered by script/release.sh, which fills in the url and sha256.
class Sigillum < Formula
  desc "Makes coding agents show visual proof of UI work, in the chat or on Telegram"
  homepage "https://github.com/prof18/sigillum"
  url "https://github.com/prof18/sigillum/releases/download/v0.5.0/sigillum-0.5.0-darwin-universal.tar.gz"
  sha256 "35a2c0401846c3c5793cbde8676f94cb5b99ddb8eb6c24e94486fea22d85b449"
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
