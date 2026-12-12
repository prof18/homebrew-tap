# claudup — one Claude Code Remote Control bridge per project, kept running by launchd.
#
# Binaries come from the release archives rather than being built here: the
# version is stamped at link time, and a formula that compiled from source
# would report "dev" unless it reproduced that stamp exactly.
#
# macOS only: claudup drives launchd.
class Claudup < Formula
  desc "Keep one Claude Code Remote Control bridge running per project"
  homepage "https://github.com/prof18/claudup"
  version "0.1.1"
  license "MIT"

  depends_on :macos

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/prof18/claudup/releases/download/v0.1.1/claudup_v0.1.1_darwin_arm64.tar.gz"
      sha256 "6137f31fee02ccfd25da627a7b799aade22b9bc611068fb061857e94700e19d1"
    else
      url "https://github.com/prof18/claudup/releases/download/v0.1.1/claudup_v0.1.1_darwin_amd64.tar.gz"
      sha256 "adf7d80b72f0eb9040e5244dcd374762ac7df9c144531d64484bfd66f2de778b"
    end
  end

  def install
    bin.install "claudup"
    pkgshare.install "hermes-plugin"
  end

  def caveats
    <<~EOS
      Write a starter config, edit it, then start the always-on bridges:

        claudup init
        claudup up

      LaunchAgents run #{HOMEBREW_PREFIX}/bin/claudup, so they keep working across
      upgrades. Running bridges keep the old binary until `claudup restart <name>`.

      Optional /rc Telegram command for Hermes:

        ln -s #{opt_pkgshare}/hermes-plugin/claudup-rc ~/.hermes/plugins/claudup-rc
    EOS
  end

  test do
    assert_equal "claudup v#{version}", shell_output("#{bin}/claudup version").strip

    ENV["CLAUDUP_CONFIG"] = (testpath/"claudup.toml").to_s
    assert_match "wrote", shell_output("#{bin}/claudup init")
    assert_match "alert_command = []", (testpath/"claudup.toml").read
  end
end
