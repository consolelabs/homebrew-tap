class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.18.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.18.1/repokit_0.18.1_darwin_arm64.tar.gz"
      sha256 "a404a4101bbe5588da1a0a0300e8f59d99270c4e42512a8ef94a32eaef8b3dd0"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.18.1/repokit_0.18.1_darwin_amd64.tar.gz"
      sha256 "cce7e360a864a6302eec4525038c7ad0d3de3f964f8f18894a0ea86f2c18bae3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.18.1/repokit_0.18.1_linux_arm64.tar.gz"
      sha256 "24555ef52cc84a7419ab1bdfb5c0233715a0488141190310a0fa45771a888fcf"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.18.1/repokit_0.18.1_linux_amd64.tar.gz"
      sha256 "48b8cd9c97fb0c460aae96114a032e0a6bd7874c9a7b371f455c6c1858353184"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
