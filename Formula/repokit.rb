class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.25.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.25.0/repokit_0.25.0_darwin_arm64.tar.gz"
      sha256 "6b1be6fbcfe78ee8a14841ec2cb693e21d9384eb21136cc391b472778b5b1625"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.25.0/repokit_0.25.0_darwin_amd64.tar.gz"
      sha256 "c6da0a3bde9ba7134b7eb85d9f1a62ec2e85e9c3e87564a152c9ff5ff3b1d16a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.25.0/repokit_0.25.0_linux_arm64.tar.gz"
      sha256 "af11800c32479d674a4ca4cf383ac03e05bc89fb899885f619d63643ecffb1d8"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.25.0/repokit_0.25.0_linux_amd64.tar.gz"
      sha256 "744ac83e32fb19981d71c442174a6b5912ad0aaffd8d0a43981c83515fa9d801"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
