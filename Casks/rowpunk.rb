cask "rowpunk" do
  version "1.0.1"
  sha256 "283998d9a25f778d8c2a4e6daf14c39398b158bf8d0a4097463a8d5c9c36f9d1"

  url "https://statics.fore.studio/rowpunk/downloads/Rowpunk-#{version}.dmg"
  name "Rowpunk"
  desc "Viewer and editor for CSV, JSON, Parquet and Excel files"
  homepage "https://rowpunk.com/"

  livecheck do
    url "https://statics.fore.studio/rowpunk/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Rowpunk.app"

  # quit asks through System Events, which a Terminal without Automation access can't; the
  # signal ends it anyway.
  uninstall quit:   "com.forestudio.Rowpunk",
            signal: [["TERM", "com.forestudio.Rowpunk"]]

  zap trash: [
    "~/Library/Application Support/Rowpunk",
    "~/Library/Caches/com.forestudio.Rowpunk",
    "~/Library/Containers/com.forestudio.Rowpunk.Preview",
    "~/Library/HTTPStorages/com.forestudio.Rowpunk",
    "~/Library/Logs/Rowpunk",
    "~/Library/Preferences/com.forestudio.Rowpunk.licensing.check.plist",
    "~/Library/Preferences/com.forestudio.Rowpunk.plist",
  ]
end
