cask "notchisland" do
  version "1.1.1"
  sha256 "c5f269b569e817ba4f4ba15e70043374414a59b04cf7ddb9ca20ed2641bbdfcd"

  url "https://github.com/Sorin2003/NotchIsland/releases/download/v#{version}/NotchIsland-#{version}.dmg"
  name "NotchIsland"
  desc "Media player in the MacBook notch"
  homepage "https://eightyit.ro/notchisland/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "NotchIsland.app"

  uninstall quit: "com.sorin.NotchIsland"

  zap trash: [
    "~/Library/Caches/com.sorin.NotchIsland",
    "~/Library/HTTPStorages/com.sorin.NotchIsland",
    "~/Library/Preferences/com.sorin.NotchIsland.plist",
  ]

  caveats <<~EOS
    NotchIsland is not notarized by Apple, so macOS blocks it the first time:
      1. Open NotchIsland from Applications and click Done.
      2. Go to System Settings > Privacy & Security, scroll down to
         NotchIsland, click Open Anyway and confirm.

    It has no icon in the Dock or menu bar. Point at the notch to open it.
  EOS
end
