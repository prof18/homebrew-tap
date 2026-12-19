# Regesto — a knowledge base your agents consult, not a memory they carry.
#
# Binaries come from the release archives rather than being built here: the
# version is stamped at link time, and a formula that compiled from source
# would report "unknown" unless it reproduced that stamp exactly.
class Regesto < Formula
  desc "Knowledge base your coding agents consult before they act"
  homepage "https://github.com/prof18/regesto"
  version "0.8.5"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/prof18/regesto/releases/download/v0.8.5/regesto_v0.8.5_darwin_arm64.tar.gz"
      sha256 "209e5f6e0c435c60c07985ae469f7a2e99146d525e09cac936a6ba4593110f52"
    else
      url "https://github.com/prof18/regesto/releases/download/v0.8.5/regesto_v0.8.5_darwin_amd64.tar.gz"
      sha256 "070816728b372a796602b846eadb3869515f52d9fca3ee8bd21019bce46d38c3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/prof18/regesto/releases/download/v0.8.5/regesto_v0.8.5_linux_arm64.tar.gz"
      sha256 "241f78336b93da1f61305e8c9e7bdf0308303bbd226d9f7d0124ba9aa433d757"
    else
      url "https://github.com/prof18/regesto/releases/download/v0.8.5/regesto_v0.8.5_linux_amd64.tar.gz"
      sha256 "c10883e9be19a9f5c21ea70827bf42d4b6642bbb5b4939a16de7a7e3dace2864"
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
