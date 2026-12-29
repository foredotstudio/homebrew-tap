cask "datapunk" do
  version "1.1"
  sha256 "d36ade3ba76570d4528296bb5ec74adbb856c32622a2c010ccfb537d317b901b"

  url "https://statics.fore.studio/datapunk/downloads/Datapunk-#{version}.dmg"
  name "Datapunk"
  desc "Client for PostgreSQL, MySQL and SQLite databases, for people and AI agents"
  homepage "https://datapunk.app/"

  livecheck do
    url "https://statics.fore.studio/datapunk/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Datapunk.app"

  # quit asks through System Events, which a Terminal without Automation access can't; the
  # signal ends it anyway.
  uninstall quit:   "com.forestudio.Datapunk",
            signal: [["TERM", "com.forestudio.Datapunk"]]

  zap trash: [
    "~/Library/Application Support/Datapunk",
    "~/Library/Caches/com.forestudio.Datapunk",
    "~/Library/HTTPStorages/com.forestudio.Datapunk",
    "~/Library/Preferences/com.forestudio.Datapunk.plist",
  ]
end
