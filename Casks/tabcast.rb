cask "tabcast" do
  version "1.1.7"
  sha256 "67a46422acfb986b299e7a3320f660a9f828d810f0d5565ea28a36d606da639e"

  url "https://statics.fore.studio/tabcast/downloads/Tabcast-#{version}.dmg"
  name "Tabcast"
  desc "Search every browser tab and app window, with a window switcher"
  homepage "https://tabcastmac.com/"

  livecheck do
    url "https://statics.fore.studio/tabcast/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Tabcast.app"

  # quit asks through System Events, which a Terminal without Automation access can't; the
  # signal ends it anyway.
  uninstall quit:   "com.forestudio.Tabcast",
            signal: [["TERM", "com.forestudio.Tabcast"]]

  zap trash: [
    "~/Library/Application Support/Tabcast",
    "~/Library/Caches/com.forestudio.Tabcast",
    "~/Library/HTTPStorages/com.forestudio.Tabcast",
    "~/Library/Preferences/com.forestudio.Tabcast.plist",
  ]
end
