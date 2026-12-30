class Crosstalk < Formula
  desc "Message other running agent sessions (Claude Code, Codex) by name"
  homepage "https://getcrosstalk.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GoodOlClint/CrossTalk/releases/download/v0.4.1/crosstalk-v0.4.1-macos-universal.zip"
      sha256 "4aef9ff5ff51df95a9d3084984661258a3c61fe4b1b046aeb9770b9156d7968f"
    end
    on_intel do
      url "https://github.com/GoodOlClint/CrossTalk/releases/download/v0.4.1/crosstalk-v0.4.1-macos-universal.zip"
      sha256 "4aef9ff5ff51df95a9d3084984661258a3c61fe4b1b046aeb9770b9156d7968f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/GoodOlClint/CrossTalk/releases/download/v0.4.1/crosstalk-v0.4.1-linux-amd64.tar.gz"
      sha256 "c49ed3b313c8efd64768d091db3e93e9c14da1af2a10236cf7b901b170f5921d"
    end
    on_arm do
      url "https://github.com/GoodOlClint/CrossTalk/releases/download/v0.4.1/crosstalk-v0.4.1-linux-arm64.tar.gz"
      sha256 "efbefd1dd553513b5da6c37493ee8cc8ef2a449cf76229660f275925bab58b73"
    end
  end

  def install
    bin.install "crosstalk"
  end

  def caveats
    <<~EOS
      Register CrossTalk with Claude Code and Codex:
        crosstalk install
      After `brew upgrade crosstalk`, running sessions refresh on their own once they are idle,
      and the plugin update runs on its own once the first session on the new version binds (unless `crosstalk install` already did it); a Codex thread binds at its first CrossTalk tool call.
      `crosstalk install` stays the manual path, and the only way to change registration, allow rules, PATH or Codex config.
      A session started before this feature, or with CROSSTALK_NO_AUTO_REFRESH=1, needs a restart by hand;
      with CROSSTALK_NO_AUTO_REFRESH=1 also run `crosstalk install`, which updates the plugin and gateway.
      `crosstalk install --check` (K11) lists shims that have not refreshed.
      Before `brew uninstall crosstalk`, run:
        crosstalk uninstall
      Restart running Claude and Codex sessions after uninstall.
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/crosstalk version").strip
  end
end
