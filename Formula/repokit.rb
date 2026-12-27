class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.24.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.24.0/repokit_0.24.0_darwin_arm64.tar.gz"
      sha256 "b86b79aee91cc2e015b868b607e078c23faef78bcd54729c31b04eee399cc189"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.24.0/repokit_0.24.0_darwin_amd64.tar.gz"
      sha256 "b81345c8cab1c7824e6bdc88237e5ff162f29ee5ff93d24cd1d0ba817244c85e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.24.0/repokit_0.24.0_linux_arm64.tar.gz"
      sha256 "f04d8ecfb3bd777d125fde0a15250ff0fdeb27ed2be8225f482559f2e6a152d3"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.24.0/repokit_0.24.0_linux_amd64.tar.gz"
      sha256 "4c9eed6b02ecb922e45ec2e4c6a2992cf3fc4a7ca065972006bce6de004c863c"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
