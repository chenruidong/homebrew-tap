cask "two-of-coins-studio" do
  version "3.8.6"
  sha256 "796d0de652660ea0188a5e49409501fb1a565a56e70f2c87ec0c2020111b5007"

  url "https://github.com/chenruidong/two-of-coins-studio/releases/download/v#{version}/Two-Of-Coins-Studio-#{version}-arm64.dmg"
  name "Two Of Coins Studio"
  desc "Local podcast editor with bilingual Whisper transcription"
  homepage "https://github.com/chenruidong/two-of-coins-studio"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Two Of Coins Studio.app"

  zap trash: [
    "~/Library/Application Support/Podcast Studio",
    "~/Library/Preferences/com.twoofcoins.studio.plist",
  ]

  caveats <<~EOS
    Speech models are downloaded inside the app and preserved across upgrades.
  EOS
end
