class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.1.0/repokit_0.1.0_darwin_arm64.tar.gz"
      sha256 "176d10ec05653d945d19207a65105fab1aa1d68a294cd699edb85eca06f493ca"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.1.0/repokit_0.1.0_darwin_amd64.tar.gz"
      sha256 "34b9fdfd96c4e8fdf6322d823b04deee50d9c49e410c9bcaaf92de1899cab47b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.1.0/repokit_0.1.0_linux_arm64.tar.gz"
      sha256 "bc6afeba5c924ed747261fb437310c13bc091de78de3b0716e1c5080286f2f9c"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.1.0/repokit_0.1.0_linux_amd64.tar.gz"
      sha256 "2bb68920c9952e5d92955c53c1b863c340cb51786cd2db5e3aaec1543ee3a5b5"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
