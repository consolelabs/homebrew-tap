class Hemorrhage < Formula
  desc "See what your Mac can lose, then lose it"
  homepage "https://hemorrhage.console.so/"
  url "https://github.com/consolelabs/hemorrhage/releases/download/v0.1.2/hemorrhage-macos-arm64.tar.gz"
  sha256 "9b07d890ce54ab185dd3db7b668dff23ff532b9480a042362923b46a6eddc966"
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
