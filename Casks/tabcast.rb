cask "tabcast" do
  version "1.1.2"
  sha256 "2805cd11c18fff26888fe83d9819e0246115a4be80f573db87e0bc3aa7151c58"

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
