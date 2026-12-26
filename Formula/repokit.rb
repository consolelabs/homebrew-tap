class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.19.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.19.0/repokit_0.19.0_darwin_arm64.tar.gz"
      sha256 "dc9f7213837708c13081605c8aec89e2af51bf0f6c8e57f677e27c9a04a1ce56"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.19.0/repokit_0.19.0_darwin_amd64.tar.gz"
      sha256 "9f3d436905904aba398b22731c5fc74260763776c44ff13128de2a8e8bcd0d12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.19.0/repokit_0.19.0_linux_arm64.tar.gz"
      sha256 "ce2c18e256aac5751b5aac0a02cf53910449b2249ec95ed4644fe1ddfe5c1181"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.19.0/repokit_0.19.0_linux_amd64.tar.gz"
      sha256 "e0f53a041b2bdd4609bcdd06fc3a62f6a16d5fe27e85847984ecaa40e36861c8"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
