class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.8.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.8.0/repokit_0.8.0_darwin_arm64.tar.gz"
      sha256 "f81bef4502dfed9105a8d26a0238555dbec8ada8afb2f29daa62e8297c6e7977"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.8.0/repokit_0.8.0_darwin_amd64.tar.gz"
      sha256 "7f2573f953a2e468f608050ad39d0c27575cbe68e4e5067ceee9bd0410ddbb2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.8.0/repokit_0.8.0_linux_arm64.tar.gz"
      sha256 "f9a46198ccd9bb231868fe4f0349697d70f8e8254bb3c529a9bf59be411833f6"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.8.0/repokit_0.8.0_linux_amd64.tar.gz"
      sha256 "fa9db8bccf00b22448ab67180d6c256a3d916f6871ca185ff827023543a887b1"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
