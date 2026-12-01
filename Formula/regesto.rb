# Regesto — a knowledge base your agents consult, not a memory they carry.
#
# Binaries come from the release archives rather than being built here: the
# version is stamped at link time, and a formula that compiled from source
# would report "unknown" unless it reproduced that stamp exactly.
class Regesto < Formula
  desc "Knowledge base your coding agents consult before they act"
  homepage "https://github.com/prof18/regesto"
  version "0.8.4"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/prof18/regesto/releases/download/v0.8.4/regesto_v0.8.4_darwin_arm64.tar.gz"
      sha256 "668188818f11ead8221ab454f2fcee36777e8e55c1b2c778c2f68fb68ed7665d"
    else
      url "https://github.com/prof18/regesto/releases/download/v0.8.4/regesto_v0.8.4_darwin_amd64.tar.gz"
      sha256 "2eb08fc0f260ac428845567161dca621111b290066330db7872ca306f7ea0074"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/prof18/regesto/releases/download/v0.8.4/regesto_v0.8.4_linux_arm64.tar.gz"
      sha256 "ef77965f7874f1e5b89521530ccae3ac11a0368771bd1e88d0c1c0d77be8e5fe"
    else
      url "https://github.com/prof18/regesto/releases/download/v0.8.4/regesto_v0.8.4_linux_amd64.tar.gz"
      sha256 "be8b24ceb01991bb06111af4f6b2a71cacd8f10dc96cf5b749b0d2b5bde44ede"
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
