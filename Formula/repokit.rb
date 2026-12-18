class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.12.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.1/repokit_0.12.1_darwin_arm64.tar.gz"
      sha256 "da14766204de3cab1d7cb2a8ffd803a13cd6ad6b0c3677f4689be4cc9e9b6b76"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.1/repokit_0.12.1_darwin_amd64.tar.gz"
      sha256 "111520cc0bc2631b640f4c09d286f38684a57d0426b2fd8da02e72338efbde6c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.1/repokit_0.12.1_linux_arm64.tar.gz"
      sha256 "5226c71e4db1897b840bcf52bb222922b0b5de135f360949935d6f71bf03b105"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.12.1/repokit_0.12.1_linux_amd64.tar.gz"
      sha256 "98c36e8db094b58b42939d7bc9c6bc66ed268115c5a5a163ede80bd7a053d226"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
