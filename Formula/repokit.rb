class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.2.0/repokit_0.2.0_darwin_arm64.tar.gz"
      sha256 "ca9d530c8ac3ceaf086d91a38ec0cd64ecb33576e8ccf30f94bdf6880f95ea4f"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.2.0/repokit_0.2.0_darwin_amd64.tar.gz"
      sha256 "065c631eae294643695b50db7d35807b591493e719b204d6e0b7ec6efdfe6581"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.2.0/repokit_0.2.0_linux_arm64.tar.gz"
      sha256 "14a826623f133416ea28f9b2fdf9c98edb5a7c6311d329a49f34e1aacf489fc7"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.2.0/repokit_0.2.0_linux_amd64.tar.gz"
      sha256 "ffe22589ad37da861015eb897b426ec7925c01c5b2fab1c4f91b9d2b6f2ebe97"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
