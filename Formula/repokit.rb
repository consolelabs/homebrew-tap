class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.26.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.26.0/repokit_0.26.0_darwin_arm64.tar.xz"
      sha256 "3d2f7adcb6395dbf3fca2db89857f7c2292df94bea870c8f52e59fe9024a29c7"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.26.0/repokit_0.26.0_darwin_amd64.tar.xz"
      sha256 "6d7bb15fa65bb9d79667fc3ea85d9c1d539cee2a09e816df471f7f29d945b926"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.26.0/repokit_0.26.0_linux_arm64.tar.xz"
      sha256 "53278ffc0ca51423d0cdf49a168f6b2d89e069715e5c5cbf8cee845679359167"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.26.0/repokit_0.26.0_linux_amd64.tar.xz"
      sha256 "dc42320972900637f23d18d60fa87d42fc9222c5ff432b3d16c163b45085bd1c"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
