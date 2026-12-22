class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.15.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.1/repokit_0.15.1_darwin_arm64.tar.gz"
      sha256 "d2020a8b2bdb1362922194ca33c5c7f2ab7acefedbd410f374d5f3516b5bee82"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.1/repokit_0.15.1_darwin_amd64.tar.gz"
      sha256 "cd253c4d7aa68a7abf7268f1452d5fc6daa5df97470472a324014a50a9f9c21d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.1/repokit_0.15.1_linux_arm64.tar.gz"
      sha256 "d3ada993b4fa3baf2d08566e8564549df8f289acf450905c90ec4127910007f7"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.1/repokit_0.15.1_linux_amd64.tar.gz"
      sha256 "17bcd41b81769d3d48b7302255b7784a736e1f8e43209c6ccb1caa2d6a51f3db"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
