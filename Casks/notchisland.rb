cask "notchisland" do
  version "1.1.2"
  sha256 "3007a7cf932dc18b906b3843f369abfaaf16a5bb6189fe114899d61820fa5726"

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
