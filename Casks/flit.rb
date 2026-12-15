cask "flit" do
  version "2.1.0"
  sha256 "e5cb403c0ebebc327049f86c684803e0c6466597f820277d2fd5bcadc7e3c867"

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
