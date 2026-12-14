class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.6.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.1/repokit_0.6.1_darwin_arm64.tar.gz"
      sha256 "db9bd0a60da8cf89d71fc9e6b5368d556f94f7d6a103cd74982361498f656b04"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.1/repokit_0.6.1_darwin_amd64.tar.gz"
      sha256 "8458db2d80f53b3c49051704d84957ddfa5479eb7e9c66b970e75d824006d880"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.1/repokit_0.6.1_linux_arm64.tar.gz"
      sha256 "b44b4fc77998c921d522d613c961ae4cb1ef563aff3fe4ffd6e86e48f9aa1de8"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.1/repokit_0.6.1_linux_amd64.tar.gz"
      sha256 "11afc6d03f8912b3d0a9c33dc09afb9990189b35384665cbb95017292756a924"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
