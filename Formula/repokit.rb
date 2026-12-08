class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.4.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.4.0/repokit_0.4.0_darwin_arm64.tar.gz"
      sha256 "492b1e460a045a36b50973f903bb9dc41e81bd6b0c5903bfe9d7b8ec8423bc36"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.4.0/repokit_0.4.0_darwin_amd64.tar.gz"
      sha256 "d1a4a78f60548cfa496b17c0d646ecc184ab4de222a344c225dbcb978d4fea30"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.4.0/repokit_0.4.0_linux_arm64.tar.gz"
      sha256 "e202074b228f3dd20a94684a3cda25eae68c993da945802abd6c4ecc4ca254a1"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.4.0/repokit_0.4.0_linux_amd64.tar.gz"
      sha256 "b48fcc21539c87095fc4cc6cbf6598770dbae2113841d62c468fba087b93f199"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
