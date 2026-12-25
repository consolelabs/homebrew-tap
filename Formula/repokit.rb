class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.17.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.17.0/repokit_0.17.0_darwin_arm64.tar.gz"
      sha256 "a5e0dfe7b531b6834725f8167595a7506946b7af35abc113909344ae0a430227"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.17.0/repokit_0.17.0_darwin_amd64.tar.gz"
      sha256 "459dae5e2ade38cd39bf8e27b1e4268f9d65385754f9e6dca01f30be2cbbc1f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.17.0/repokit_0.17.0_linux_arm64.tar.gz"
      sha256 "01638c1c7fb2c0096f11bc06706a92153a8ca0e76a402f933e99d9ad1054e448"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.17.0/repokit_0.17.0_linux_amd64.tar.gz"
      sha256 "c33229f77bd245fc6972293d6e6a1039ef5223a7f5b3804057f1f9320e74198a"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
