cask "spacedown" do
  version "1.6.0"
  sha256 "03a209d0e5787a660c3e1ce05c1bce7874ff388873a71653907aa6d63dc64912"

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
