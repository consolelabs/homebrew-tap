class Handout < Formula
  desc "Publish files, folders, and dev servers at a link on your own domain"
  homepage "https://github.com/consolelabs/handout"
  url "https://github.com/consolelabs/handout/archive/refs/tags/v0.11.0.tar.gz"
  sha256 "02f6f89cd3409c452bf4e8d253e4827d4f4c1854f2b9d31f388699ebc0008278"
  license "MIT"
  head "https://github.com/consolelabs/handout.git", branch: "main"

  depends_on "caddy"
  depends_on "cloudflared"
  depends_on "jq"

  def install
    # releases before the rename ship bin/share only
    src = File.exist?("bin/handout") ? "bin/handout" : "bin/share"
    bin.install src => "handout"
    # existing scripts and login services call share
    bin.install_symlink "handout" => "share"
  end

  def caveats
    <<~EOS
      Next: handout setup s.example.com
        A browser opens for the Cloudflare login; handout does the rest,
        including a login service that keeps your links up.
        The share command still works: it is the same program.

      Menu bar app: brew install --cask consolelabs/tap/handout
        Installs Handout, a menu bar app that shows shares and status.

      Optional: brew install pandoc gh
        pandoc renders handed-out markdown to HTML; gh warns when a
        handout comes from a private GitHub repo.
    EOS
  end

  test do
    assert_match "setup", shell_output("#{bin}/handout --help")
    assert_equal shell_output("#{bin}/handout --help"), shell_output("#{bin}/share --help")
    ENV["SHARE_ROOT"] = testpath/"root"
    ENV["SHARE_CONFIG_DIR"] = testpath/"config"
    shell_output("#{bin}/handout ls")
  end
end
