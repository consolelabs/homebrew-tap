class Runnerpool < Formula
  desc "Ephemeral multi-node, multi-OS GitHub Actions CI runner pool"
  homepage "https://github.com/consolelabs/runnerpool"
  version "0.9.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/consolelabs/runnerpool/releases/download/v0.9.1/runnerpool_0.9.1_darwin_arm64.tar.gz"
      sha256 "d0427633f04ac0b429646cea76a5a50a1e2890b54f53ae32a9acc430bd12384a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/consolelabs/runnerpool/releases/download/v0.9.1/runnerpool_0.9.1_linux_amd64.tar.gz"
      sha256 "9238c1ec62234f3fb7c06352d562918b827639a6b60617b1400ee7eb05d95fa7"
    end

    on_arm do
      url "https://github.com/consolelabs/runnerpool/releases/download/v0.9.1/runnerpool_0.9.1_linux_arm64.tar.gz"
      sha256 "e0690f2756c9584ca456b896cc1fdeb4641b86a19e20488bc92d66b9bec46ed6"
    end
  end

  def install
    bin.install "runnerpool"
    # One program. The old name runs the Hub, as runnerpool hub serve does.
    bin.install_symlink "runnerpool" => "runnerpool-hub"
  end

  def caveats
    <<~EOS
      The runnerpool services run their own copies of this program. After an upgrade, move them with:
        runnerpool update --programs-only
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/runnerpool version")
    assert_match version.to_s, shell_output("#{bin}/runnerpool-hub version --json")
  end
end
