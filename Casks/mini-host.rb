cask "mini-host" do
  version "1.0.0"
  sha256 "20e7905123f1c9195abeb9305991336149aeedf1163f483e073f0713223f135f"

  url "https://github.com/consolelabs/minihost/releases/download/v#{version}/Mini-Host-#{version}-macos.zip"
  name "Mini Host"
  desc "See and look after the machines and services at home"
  homepage "https://github.com/consolelabs/minihost"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Mini Host.app"
  binary "#{appdir}/Mini Host.app/Contents/Helpers/minihost-cli", target: "minihost"

  # Homebrew quits the app before an update too. The login item is not named here: an update would take it away.
  uninstall quit: "so.console.minihost"

  # Only `brew uninstall --zap` moves these to the Trash, with your settings in ~/.config/minihost.
  zap trash: [
    "~/.config/minihost",
    "~/.local/state/minihost",
    "~/.local/state/minihost-app",
    "~/Library/Application Support/Mini Host",
    "~/Library/Caches/so.console.minihost",
    "~/Library/Preferences/so.console.minihost.plist",
    "~/Library/Saved Application State/so.console.minihost.savedState",
  ]
end
