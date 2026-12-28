cask "spacedown" do
  version "1.7.0"
  sha256 "6ba5143f8c953d035dc0526dd590a329087ccf1cc022ab2c7ba595a5baffd5b3"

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
