class Crosstalk < Formula
  desc "Message other running agent sessions (Claude Code, Codex) by name"
  homepage "https://getcrosstalk.dev"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/GoodOlClint/CrossTalk/releases/download/v0.4.0/crosstalk-v0.4.0-macos-universal.zip"
      sha256 "5668c04768e21fef66337409926bb65c956be5866ba3f9f11b603eb80221c3d6"
    end
    on_intel do
      url "https://github.com/GoodOlClint/CrossTalk/releases/download/v0.4.0/crosstalk-v0.4.0-macos-universal.zip"
      sha256 "5668c04768e21fef66337409926bb65c956be5866ba3f9f11b603eb80221c3d6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/GoodOlClint/CrossTalk/releases/download/v0.4.0/crosstalk-v0.4.0-linux-amd64.tar.gz"
      sha256 "110928700b1b11659d2d1ac3aa370260aa42757f7a7f37f5f65e6eeec3ae47c2"
    end
    on_arm do
      url "https://github.com/GoodOlClint/CrossTalk/releases/download/v0.4.0/crosstalk-v0.4.0-linux-arm64.tar.gz"
      sha256 "ab43e588bc5ad3ccfd25c7262d1e8e8fe8f796a933a867668cca2e8ce43f414f"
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
