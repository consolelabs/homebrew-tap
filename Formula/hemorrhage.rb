class Hemorrhage < Formula
  desc "See what your Mac can lose, then lose it"
  homepage "https://hemorrhage.console.so/"
  url "https://github.com/consolelabs/releases/releases/download/hemorrhage-v0.1.0/hemorrhage-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "8c95c55ee531027615186da7aac3a63b8dd9ed5a059ca3060a701965a65fb5da"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "hemorrhage"
    bin.install_symlink "hemorrhage" => "hem"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hemorrhage --version")
    assert_match version.to_s, shell_output("#{bin}/hem --version")
  end
end
