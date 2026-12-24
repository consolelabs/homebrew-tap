class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.16.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.16.0/repokit_0.16.0_darwin_arm64.tar.gz"
      sha256 "d7c1b89d38657a4b5125aca714a3eb2969894701695352aa884afd387b8ad08d"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.16.0/repokit_0.16.0_darwin_amd64.tar.gz"
      sha256 "25d958be3e3eea6603c9df560cad103597649a9384bbdaa4545e05eed7696395"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.16.0/repokit_0.16.0_linux_arm64.tar.gz"
      sha256 "209bd7d07696a4cf25a4114d5575ee35f13a385487b0c8184c0dfa32e2e60e44"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.16.0/repokit_0.16.0_linux_amd64.tar.gz"
      sha256 "865bff040665442abe6c4748f2005d200aba4044a968381d95d07d386f9f7295"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
