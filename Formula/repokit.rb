class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.13.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.13.0/repokit_0.13.0_darwin_arm64.tar.gz"
      sha256 "a9280f8965ea50d62fcd89b67cbc184247b686d21494975b52de4a6b8d93825a"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.13.0/repokit_0.13.0_darwin_amd64.tar.gz"
      sha256 "670f4d98203012d181aff8da4cf846b53925c5911207952cdce18d8809b4b9ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.13.0/repokit_0.13.0_linux_arm64.tar.gz"
      sha256 "f9f22990c941c57fcc6fd23e49d0f01c53de1000f0cd0fac111f3f084386501d"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.13.0/repokit_0.13.0_linux_amd64.tar.gz"
      sha256 "4d34fad019c8c4567cc8170f77f35ddbb2ea91f060fd55cf1c2fe11ddf9318bf"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
