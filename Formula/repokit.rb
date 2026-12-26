class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.21.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.21.0/repokit_0.21.0_darwin_arm64.tar.gz"
      sha256 "a4f86a2cb3137325baffbf28eb95bc8502d1e4a04c7c308715f2277dd206b101"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.21.0/repokit_0.21.0_darwin_amd64.tar.gz"
      sha256 "3890fe4b211d297998bbbb1571f9f8532d2829d079910e744b5bef10c673b634"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.21.0/repokit_0.21.0_linux_arm64.tar.gz"
      sha256 "126b6d34e4f50a5ce2e19d6dfb69f184a88c5435f1bb43083a874a645cee1c39"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.21.0/repokit_0.21.0_linux_amd64.tar.gz"
      sha256 "8954622cd8d5c885d4252e7549a113a98c43b1dd6e99fc5bff667938df54dde9"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
