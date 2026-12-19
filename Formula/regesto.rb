# Regesto — a knowledge base your agents consult, not a memory they carry.
#
# Binaries come from the release archives rather than being built here: the
# version is stamped at link time, and a formula that compiled from source
# would report "unknown" unless it reproduced that stamp exactly.
class Regesto < Formula
  desc "Knowledge base your coding agents consult before they act"
  homepage "https://github.com/prof18/regesto"
  version "0.8.6"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/prof18/regesto/releases/download/v0.8.6/regesto_v0.8.6_darwin_arm64.tar.gz"
      sha256 "174cfe3e836020c54f98c89a6285281cc3fca18dfb4fc045455b2b85ef1cb508"
    else
      url "https://github.com/prof18/regesto/releases/download/v0.8.6/regesto_v0.8.6_darwin_amd64.tar.gz"
      sha256 "41367e383c8aaf92a5ac9322e0973434d3f1996e1a17d232465c0632750749ec"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/prof18/regesto/releases/download/v0.8.6/regesto_v0.8.6_linux_arm64.tar.gz"
      sha256 "8fb6559f8e21eb121e637195d26983fc3937b5a0eddec07ee9221316ca406e1a"
    else
      url "https://github.com/prof18/regesto/releases/download/v0.8.6/regesto_v0.8.6_linux_amd64.tar.gz"
      sha256 "a2cafd1d19d076e1a015aeeceabd8e12ae8db1d5556d2700a0cc308edefda1da"
    end
  end

  def install
    bin.install "regesto"
  end

  def caveats
    <<~EOS
      Create a knowledge base, then wire it into your agents:

        regesto init --dir ~/regesto-kb --examples
        ~/regesto-kb/bin/regesto-install

      After upgrading regesto itself, refresh the files it wrote into your
      instance:

        regesto upgrade
    EOS
  end

  test do
    # Tags carry the "v"; Homebrew's `version` does not.
    assert_match "regesto v#{version}", shell_output("#{bin}/regesto version")

    # The binary's real job is scaffolding a working instance, so the test
    # does that rather than only checking that it runs.
    system bin/"regesto", "init", "--dir", testpath/"kb", "--machine", "test"
    assert_predicate testpath/"kb/bin/regesto-search", :exist?
    assert_predicate testpath/"kb/SCHEMA.md", :exist?
  end
end
