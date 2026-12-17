class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.9.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.9.0/repokit_0.9.0_darwin_arm64.tar.gz"
      sha256 "a4770a55f39d75b4eee42e548bd03b3609f8716148f0244b24e5bd8162437046"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.9.0/repokit_0.9.0_darwin_amd64.tar.gz"
      sha256 "0c2643bf166c8fbf1327dd852c8b4276797e3f74efaf08b0f2ac64894af9edb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.9.0/repokit_0.9.0_linux_arm64.tar.gz"
      sha256 "3ae932e3c290ad8a7cce2c4f17339b08d3eb4ef626db1305d57327592c892c51"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.9.0/repokit_0.9.0_linux_amd64.tar.gz"
      sha256 "9a1f9847f44381c607819fe2e6ae29fa13ccb29608f0afddd776294f9d66f2b5"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
