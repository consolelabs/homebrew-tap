class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.12.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.3/repokit_0.12.3_darwin_arm64.tar.gz"
      sha256 "a11bc63f6a594ca1f7e70ff85618b1dc705d64115bded04bc438c6c05765fe2a"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.3/repokit_0.12.3_darwin_amd64.tar.gz"
      sha256 "3a0c3b5d59f4668946d54d09fe2c6d032f737d719531e2f5a542309f34c3a53d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.3/repokit_0.12.3_linux_arm64.tar.gz"
      sha256 "7b2131232d61da537c26c335488d88af32f1603ba69d169b1ac069079473d1ff"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.3/repokit_0.12.3_linux_amd64.tar.gz"
      sha256 "c142d366ccd9fe9b0d2d106935ce594c823525d5f23365df050602d761b6d697"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
