class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.10.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.10.0/repokit_0.10.0_darwin_arm64.tar.gz"
      sha256 "60063c23053a49127afdb896c37729a3a88480a3bebbe34d419e880c92476075"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.10.0/repokit_0.10.0_darwin_amd64.tar.gz"
      sha256 "f2118db8b8f539964f00891b3de8e72323b83a6eb59d6d72434ac5d132866202"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.10.0/repokit_0.10.0_linux_arm64.tar.gz"
      sha256 "0f4e822f5ae6b28da0d22301ea73465524d6038bd0690633965d899cf6a5110e"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.10.0/repokit_0.10.0_linux_amd64.tar.gz"
      sha256 "fd7fc9b8cc89d9ceb1c0062352f01015808f10841725bd474146b62bafe55695"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
