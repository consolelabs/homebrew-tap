class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.6.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.0/repokit_0.6.0_darwin_arm64.tar.gz"
      sha256 "d06e53070f49b5f0d656aee2aa4007b319a56d3ef58cb1f4b11ebd15da73a8d2"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.0/repokit_0.6.0_darwin_amd64.tar.gz"
      sha256 "6b9c717bbdb0437c15388b9ebc12e02babbcc8941ad770ee71656b4b85fda3c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.0/repokit_0.6.0_linux_arm64.tar.gz"
      sha256 "93ddd5e1fc61966c55255c7cb5ce0c35433d87bfdb7faca4a9bdd9ef883fccea"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.0/repokit_0.6.0_linux_amd64.tar.gz"
      sha256 "3ddbcb5079d0c07d6a882d9b37846bc9a77be145c8c54e1b10f73fd49ae64417"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
