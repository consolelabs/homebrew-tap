class Repokit < Formula
  desc "One repo-readiness check, one harness, one install command"
  homepage "https://github.com/consolelabs/releases"
  version "0.5.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.5.0/repokit_0.5.0_darwin_arm64.tar.gz"
      sha256 "e9ced463259d40ad5563568c5e5d9498ceb58dfbde8da5927dc799932dbbaf69"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.5.0/repokit_0.5.0_darwin_amd64.tar.gz"
      sha256 "8dbb839e3e45909473ce332c4a59e22eb3a914719b1ba2d32565da9f50eec4be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.5.0/repokit_0.5.0_linux_arm64.tar.gz"
      sha256 "2e457586888ecfc2c41028417a30be8bf6652c80c1ef88bb5288c093edf2e008"
    end

    on_intel do
      url "https://github.com/consolelabs/releases/releases/download/repokit-v0.5.0/repokit_0.5.0_linux_amd64.tar.gz"
      sha256 "e94e65a9172eb5766eda9bdde444ceba4582382a86bb175695b2676a4db20f38"
    end
  end

  def install
    bin.install "repokit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/repokit version")
  end
end
