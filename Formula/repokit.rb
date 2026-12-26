class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.18.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.18.0/repokit_0.18.0_darwin_arm64.tar.gz"
      sha256 "2f5b51edc5201bbb4d799f2781fce191c156a4a6080c55ada3b2967c3b6f0c6a"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.18.0/repokit_0.18.0_darwin_amd64.tar.gz"
      sha256 "41c7a28c5336cbbcfeac5735f5f649955d2a8cd71186c97b1d4db8d99f3d28f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.18.0/repokit_0.18.0_linux_arm64.tar.gz"
      sha256 "dbbe49c7ed80ad8acec05473dc150cd6e9ca3c45aa277646bd23f347fc861f9b"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.18.0/repokit_0.18.0_linux_amd64.tar.gz"
      sha256 "6272f2dc8dc113207c50c3c40071bdf2a8f0687ca7b7355291e4cf9e31711db6"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
