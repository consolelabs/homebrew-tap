class Deadvein < Formula
  desc "See every connection your Mac makes, and cut the ones you don't want"
  homepage "https://deadvein.console.so/"
  url "https://github.com/consolelabs/deadvein/releases/download/v0.1.0/deadvein-macos-arm64.tar.gz"
  sha256 "a38bc66ab159927b5e883cf02c95021f3f17c645974de382108e0798a4dcf342"
  license "GPL-3.0-only"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "deadvein"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/deadvein --version")
  end
end
