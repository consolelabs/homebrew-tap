class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.3.0/repokit_0.3.0_darwin_arm64.tar.gz"
      sha256 "e930fd3a4000a8e5344ff0aece3561ec59d79e3573cbc08e88675d54153fb270"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.3.0/repokit_0.3.0_darwin_amd64.tar.gz"
      sha256 "7ddcf466f134885d6bf868e24fc45dd7131f8b61e9f7cd30cd0e45d287abe9e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.3.0/repokit_0.3.0_linux_arm64.tar.gz"
      sha256 "4d67f5d77edc7a0fcc6eb34e30be116960df81e580c1f8305704dd19fd9db3d9"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.3.0/repokit_0.3.0_linux_amd64.tar.gz"
      sha256 "7d91da73f641dd7b4f6537fbdfc969ad0c404c72f714ecf581a1368dc61b10a8"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
