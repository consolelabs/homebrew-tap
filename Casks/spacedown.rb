cask "spacedown" do
  version "1.3.0"
  sha256 "bebf271990eef148594b35cb113b08e6f592d809e0e8f8b120d2cb98416c710d"

  url "https://github.com/consolelabs/spacedown/releases/download/v#{version}/Spacedown-#{version}-macos.zip"
  name "Spacedown"
  desc "Quick Look preview for Markdown files"
  homepage "https://github.com/consolelabs/spacedown"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Spacedown.app"
  binary "#{appdir}/Spacedown.app/Contents/Resources/cli/bin/spacedown"

  zap trash: [
    "~/Library/Containers/dfoundation.spacedown",
    "~/Library/Containers/dfoundation.spacedown.quicklook",
    "~/Library/Containers/foundation.d.spacedown",
    "~/Library/Containers/foundation.d.spacedown.quicklook",
    "~/Library/Group Containers/W777S7V8TN.dfoundation.spacedown",
  ]
end
