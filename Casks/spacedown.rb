cask "spacedown" do
  version "1.4.0"
  sha256 "2a027211e323db4afab9afe9152990af14ba85d4da9b9d12d01e90e3347963fe"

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
