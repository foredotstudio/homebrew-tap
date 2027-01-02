cask "rowpunk" do
  version "1.3"
  sha256 "b6e2b8dfd06519e7d5f45b6a696052af0fc1aaa3b799c72201f9f110e41a96a9"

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
  binary "#{appdir}/Rowpunk.app/Contents/Helpers/rowpunk"
  manpage "#{appdir}/Rowpunk.app/Contents/Resources/rowpunk.1"
  bash_completion "#{appdir}/Rowpunk.app/Contents/Resources/rowpunk.bash"
  zsh_completion "#{appdir}/Rowpunk.app/Contents/Resources/_rowpunk"
  fish_completion "#{appdir}/Rowpunk.app/Contents/Resources/rowpunk.fish"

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
