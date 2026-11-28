class Sigillum < Formula
  desc "Makes coding agents show visual proof of UI work, in the chat or on Telegram"
  homepage "https://github.com/prof18/sigillum"
  url "https://github.com/prof18/sigillum/releases/download/v0.3.0/sigillum-0.3.0-darwin-universal.tar.gz"
  sha256 "82388f5525deaa085951d2616ebcac4ecef70cecb37cf2891c3bd9a73374ba4f"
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
