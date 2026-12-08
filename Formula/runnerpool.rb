class Runnerpool < Formula
  desc "Ephemeral multi-node, multi-OS GitHub Actions CI runner pool"
  homepage "https://github.com/consolelabs/runnerpool"
  version "0.8.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/runnerpool/releases/download/v0.8.2/runnerpool_0.8.2_darwin_arm64.tar.gz"
      sha256 "fd93a07e0448807c4c48a21818e70cef19db12124cfd24614975badaa653e449"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/consolelabs/runnerpool/releases/download/v0.8.2/runnerpool_0.8.2_linux_amd64.tar.gz"
      sha256 "12e396dc5b82d8e5c65cfbcfc7e05cb96f90db82af482a09f17bf0c3ef0b2c4f"
    end

    on_arm do
      url "https://github.com/consolelabs/runnerpool/releases/download/v0.8.2/runnerpool_0.8.2_linux_arm64.tar.gz"
      sha256 "0bd4922f96c709fb2e2465707058cbe3a7cdd820b07be1c1dae65a1c163bef70"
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
