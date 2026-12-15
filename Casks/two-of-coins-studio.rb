cask "two-of-coins-studio" do
  version "3.2.1"
  sha256 "8d688080b24728d978d4526c2c5a089e36f33672af3b98412d71485403bd785f"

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
    Two Of Coins Studio is ad-hoc signed and not Apple-notarized.
    If macOS blocks the first launch, allow it in:
      System Settings → Privacy & Security → Open Anyway
    Or clear the quarantine attribute once after installing:
      xattr -dr com.apple.quarantine "/Applications/Two Of Coins Studio.app"

    Speech models are downloaded inside the app and preserved across upgrades.
  EOS
end
