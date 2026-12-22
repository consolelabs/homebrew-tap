class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.15.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.0/repokit_0.15.0_darwin_arm64.tar.gz"
      sha256 "8f9332923a9d42bd4c23272eb759ac7df29fef6692eb0fb10bdfee238a418cb4"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.0/repokit_0.15.0_darwin_amd64.tar.gz"
      sha256 "dfcd08892094972c428f7a8ed98ac1d135704315a16a02d8ea065e5e5118b723"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.0/repokit_0.15.0_linux_arm64.tar.gz"
      sha256 "d9e8039417ddf902fa65bdc6d4ffcf020adb487afbf6ada05f3040a00b228a58"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.15.0/repokit_0.15.0_linux_amd64.tar.gz"
      sha256 "d4fbad5df41c99c4c1c85dd6e6d0a42401e0f77db801017b4220d70fcf93f84d"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
