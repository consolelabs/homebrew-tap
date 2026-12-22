class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.14.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.14.0/repokit_0.14.0_darwin_arm64.tar.gz"
      sha256 "2359b4e51d0d268ce8c79f65e270243f2918c2c01db4dd7f0a9a01dd613eb928"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.14.0/repokit_0.14.0_darwin_amd64.tar.gz"
      sha256 "7fd0f7292456c49bbf9aa2b2384d2027b8c394d7e0a697803f9b24c93d896e8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.14.0/repokit_0.14.0_linux_arm64.tar.gz"
      sha256 "144c734a6341c21f2e5435998c25511af2636bd2e3dd571a96de1909a007e61b"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.14.0/repokit_0.14.0_linux_amd64.tar.gz"
      sha256 "a1d8de09f464b0589b6ed702fed4308e721ab37b2bdd059f1b1d8db41341eaae"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
