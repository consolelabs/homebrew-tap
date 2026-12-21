class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.13.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.13.1/repokit_0.13.1_darwin_arm64.tar.gz"
      sha256 "f8be87ac5842f193de2e4b4415182df307c063e8a7b18625efd67b1e02cfb6cd"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.13.1/repokit_0.13.1_darwin_amd64.tar.gz"
      sha256 "b0537668d262fbfbd573477d3e0eb756d45edff5c01d6503bfad60555c9c2afe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.13.1/repokit_0.13.1_linux_arm64.tar.gz"
      sha256 "cff49a22d46da7717fee7b2f0e0a5061ef699cc672beeabac87a5e42c17adf49"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.13.1/repokit_0.13.1_linux_amd64.tar.gz"
      sha256 "64c7e4bcbaaa23f630bec13d2ef82b434b1ef3f58ab68557ad50289e2abb0083"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
