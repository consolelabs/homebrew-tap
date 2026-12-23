class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.15.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.2/repokit_0.15.2_darwin_arm64.tar.gz"
      sha256 "6add06692e3ce929509f0bf268091c3b75812b2dddf24596c51ea4e299c27fad"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.2/repokit_0.15.2_darwin_amd64.tar.gz"
      sha256 "7ac949aab697302fd488ab06edaf8cdae8cf3e95f17bf9bca4d2109c9647dd5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.2/repokit_0.15.2_linux_arm64.tar.gz"
      sha256 "fdb23016d6d098bb32b72fff870e4fae92c72cff79345ccc31f43f0fd57241a7"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.2/repokit_0.15.2_linux_amd64.tar.gz"
      sha256 "2bd9700864330a3ae84084a0e8b843c18acc40b84cf8fe7aff45d3dfb1005b14"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
