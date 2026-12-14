class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.7.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.7.1/repokit_0.7.1_darwin_arm64.tar.gz"
      sha256 "60433103e62c415851cabc3641e08ea9ef4cdcffe4cd6745b010876c596afb7e"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.7.1/repokit_0.7.1_darwin_amd64.tar.gz"
      sha256 "c7cfb124838d644c756b620d8dff6d9cc3365a2e1b3b43f81bf247747fa54fae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.7.1/repokit_0.7.1_linux_arm64.tar.gz"
      sha256 "61603657e45bc8313a3b1619cb4d988846ded43c8b3c7004f10fcba8edec8700"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.7.1/repokit_0.7.1_linux_amd64.tar.gz"
      sha256 "834373d4624e395c0f60cc90d08851bb4b0ef4bffbdade558fbf188e238bccc3"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
