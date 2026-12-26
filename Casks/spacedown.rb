cask "spacedown" do
  version "1.4.1"
  sha256 "e4254e2987628f809759b4f290bb9a1e3957e97cacbe951fcff79342232b2f01"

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
