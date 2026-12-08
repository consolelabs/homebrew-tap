cask "handout" do
  version "0.11.0"
  sha256 "7975fadbe6c31dce7ddd45ff70a66c6f4c219739ac60797a8cf47acde6e9ae03"

  url "https://github.com/consolelabs/handout/releases/download/v#{version}/Handout-#{version}.zip"
  name "Handout"
  desc "Menu bar app for handout: live status, quick links, drag-to-publish"
  homepage "https://github.com/consolelabs/handout"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "consolelabs/tap/handout"
  depends_on macos: :ventura

  app "Handout.app"

  uninstall quit: "foundation.d.share.bar"

  zap trash: "~/Library/Preferences/foundation.d.share.bar.plist"
end
