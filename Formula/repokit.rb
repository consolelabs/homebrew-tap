class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.12.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.0/repokit_0.12.0_darwin_arm64.tar.gz"
      sha256 "def40cd9a68783516672da172b9dd93c13b52ffc105bcd6bf7851a7202c5c4e2"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.0/repokit_0.12.0_darwin_amd64.tar.gz"
      sha256 "e34621f782b420009173bc28909d5539bbf5bb33557da047e497cb27e0128c0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.0/repokit_0.12.0_linux_arm64.tar.gz"
      sha256 "1526f0272026229f02bc3effd1fdd79e2f885c424f878bd2c37eddd11c5d3186"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.0/repokit_0.12.0_linux_amd64.tar.gz"
      sha256 "606cdaf9327f36693a8021673c6031fb243e06f68ef8e6933c5eb8f4377808d1"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
