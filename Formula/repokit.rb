class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.22.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.22.0/repokit_0.22.0_darwin_arm64.tar.gz"
      sha256 "a313f0c91cf17bebd5a86190f2426996aa81a7d315e9056c51efcbea598ae517"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.22.0/repokit_0.22.0_darwin_amd64.tar.gz"
      sha256 "cdf1345665e2526cf8e48f90d651c0db1931960cbd733687fb12251ec61bb8e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.22.0/repokit_0.22.0_linux_arm64.tar.gz"
      sha256 "697c94c6df3dd5f1263510e5b6d27dfa640b9bae024b07bd0bf20f81b79861c9"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.22.0/repokit_0.22.0_linux_amd64.tar.gz"
      sha256 "6b35db5435e89a634e013680dd4134a915a7aecf725d781faa206d27766ab313"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
