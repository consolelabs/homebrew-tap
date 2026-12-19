class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.12.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.2/repokit_0.12.2_darwin_arm64.tar.gz"
      sha256 "f80a6a4b4d272b17be41c313106dbe8e1052b5df226cff647cdd29d778fe31f4"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.2/repokit_0.12.2_darwin_amd64.tar.gz"
      sha256 "dad030521f416f90a1e078117280dc05f9f8a2b5ed21af8f276a91af30bf172a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.2/repokit_0.12.2_linux_arm64.tar.gz"
      sha256 "d91d17aee44cc1162162d192b79be291b8bcd91dd15e6029cf27220dc2cc8c06"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.2/repokit_0.12.2_linux_amd64.tar.gz"
      sha256 "4f63e23c02b504280d7a76fd5903697557483c92f371de3681c1a471f782b9d8"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
