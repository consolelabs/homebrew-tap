class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.6.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.2/repokit_0.6.2_darwin_arm64.tar.gz"
      sha256 "4db9e69a8fb05391a037af30612b9283e7e2dfaa888c9207b3b694b0e8d4ab27"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.2/repokit_0.6.2_darwin_amd64.tar.gz"
      sha256 "a478277235c1dd969464a23128ece3b6b5d64d183e23b56edaf5d62c81445699"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.2/repokit_0.6.2_linux_arm64.tar.gz"
      sha256 "c1538a912acdfee1ffb7199b64a25a5b23fe58bee92cb3611c102796cc175470"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.6.2/repokit_0.6.2_linux_amd64.tar.gz"
      sha256 "0508d53c24ca5c941391d3f5d67ca7f65d8f167357ab99469c196434b167fbfe"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
