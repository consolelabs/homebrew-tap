cask "runnerpool" do
  version "0.9.1"
  sha256 "6e4b58898adefe2b0e3f89138bfef9b34750df0e6f133082ca3fc2c0ad5fd54e"

  url "https://github.com/consolelabs/runnerpool/releases/download/v0.9.1/runnerpool_0.9.1_desktop_darwin_aarch64.dmg"
  name "Runnerpool"
  desc "Menu-bar app for the Runnerpool CI runner pool"
  homepage "https://runnerpool.dev"

  # The app updates itself (Tauri updater), so brew does not chase new versions.
  auto_updates true

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  # One self-contained bundle, no installer package and no administrator
  # prompt. runnerpool, runnerpool-linux-bin and runnerpool-macos-bin ship
  # together in Contents/Resources/bin, so the CLI link and the pool binaries
  # always move in lockstep with the app.
  app "Runnerpool.app"
  binary "#{appdir}/Runnerpool.app/Contents/Resources/bin/runnerpool"

  uninstall quit: "so.console.runnerpool"

  zap trash: [
    "~/Library/LaunchAgents/so.console.runnerpool.login.plist",
    "~/Library/Application Support/so.console.runnerpool",
    "~/Library/Caches/so.console.runnerpool",
    "~/Library/Preferences/so.console.runnerpool.plist",
  ]
end
