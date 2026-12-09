class Runnerpool < Formula
  desc "Ephemeral multi-node, multi-OS GitHub Actions CI runner pool"
  homepage "https://github.com/consolelabs/runnerpool"
  version "0.8.3"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/runnerpool/releases/download/v0.8.3/runnerpool_0.8.3_darwin_arm64.tar.gz"
      sha256 "d7dd37bbb9f98dbb6b11ed4adda640f5245f38ed9a0741fc940c2f88280eba85"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/consolelabs/runnerpool/releases/download/v0.8.3/runnerpool_0.8.3_linux_amd64.tar.gz"
      sha256 "2ba85d4cbd6d6d0dadf147c7400f96be99ad183f29d95b5b5677c7229eab7535"
    end

    on_arm do
      url "https://github.com/consolelabs/runnerpool/releases/download/v0.8.3/runnerpool_0.8.3_linux_arm64.tar.gz"
      sha256 "ead6fa6c19c82124a037d2a478e050efff09a13bd43e1ba1df580080a56f70c9"
    end
  end

  def install
    bin.install "runnerpool"
    bin.install "runnerpool-hub"
    if OS.mac? && Hardware::CPU.arm?
      bin.install "runnerpool-linux-bin" if File.exist?("runnerpool-linux-bin")
      bin.install "runnerpool-macos-bin" if File.exist?("runnerpool-macos-bin")
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/runnerpool version")
    assert_match version.to_s, shell_output("#{bin}/runnerpool-hub version")
  end
end
