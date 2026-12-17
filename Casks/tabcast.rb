cask "tabcast" do
  version "1.0.4"
  sha256 "b88864ba9026f63791737cc89d8afedbe22722865e6840a41e3285b6e2d116d9"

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
