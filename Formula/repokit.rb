class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.20.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.20.0/repokit_0.20.0_darwin_arm64.tar.gz"
      sha256 "d26fc3aa14adabb6b6f30f628388e665fe772bd918bdc5a34c37146e2607c429"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.20.0/repokit_0.20.0_darwin_amd64.tar.gz"
      sha256 "4df1dd14a743cd9f291391105cf57b6ddf5298a26f3b7b499c1226af686a2fc2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.20.0/repokit_0.20.0_linux_arm64.tar.gz"
      sha256 "9495d3107f4f663c3b125611cfb867bc73c71913e47925885136658600566d04"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.20.0/repokit_0.20.0_linux_amd64.tar.gz"
      sha256 "282436488d72755c3a9fb9016f32d6d149e41eef9d6f4d1adadb0c76360574e4"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
