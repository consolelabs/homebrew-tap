class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.11.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.11.0/repokit_0.11.0_darwin_arm64.tar.gz"
      sha256 "6ced87133b031717e7f6f27468f599ef704dbfc81f6c2759f8aaaa64c5e267d8"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.11.0/repokit_0.11.0_darwin_amd64.tar.gz"
      sha256 "4c6e29638308a7a96088a002e8b3f5582ab7b64f341ff82963e5513e6cef09a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.11.0/repokit_0.11.0_linux_arm64.tar.gz"
      sha256 "86b788cfd4c74c6a766390db448af2255cbbf5aaba5297b98ba85c9508acf4ca"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.11.0/repokit_0.11.0_linux_amd64.tar.gz"
      sha256 "d6dd2c11c65a2efe40cf32f95d622c38178cfddcf056929d740c9b927043158c"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
