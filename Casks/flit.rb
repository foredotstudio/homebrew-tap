cask "flit" do
  version "2.2.1"
  sha256 "430d42b4e74d22d4104b3d59fb9c7c1c13fb1acc2a5dbed8fa24a45722122918"

  url "https://statics.fore.studio/flit/downloads/Flit-#{version}.dmg"
  name "Flit"
  desc "Dictation, meeting notes and transcription that run on the device"
  homepage "https://flit.fyi/"

  livecheck do
    url "https://statics.fore.studio/flit/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Flit.app"

  # quit asks through System Events, which a Terminal without Automation access can't; the
  # signal ends it anyway.
  uninstall quit:   "com.forestudio.Flit",
            signal: [["TERM", "com.forestudio.Flit"]]

  # Application Support/Flit holds the library (meetings, notes, history, transcripts) and the
  # downloaded models, so only --zap removes it.
  zap trash: [
    "~/Library/Application Support/Flit",
    "~/Library/Caches/com.forestudio.Flit",
    "~/Library/HTTPStorages/com.forestudio.Flit",
    "~/Library/Preferences/com.forestudio.Flit.plist",
    "~/Library/Saved Application State/com.forestudio.Flit.savedState",
  ]
end
