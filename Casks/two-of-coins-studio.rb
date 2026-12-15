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

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "{{appdir}}/Two Of Coins Studio.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Podcast Studio",
    "~/Library/Preferences/com.twoofcoins.studio.plist",
  ]

  caveats <<~EOS
    Two Of Coins Studio is a personal project and is not Apple-notarized.
    This cask removes the macOS quarantine attribute after install/upgrade
    so the app can launch without manually approving it in System Settings.

    Speech models are downloaded inside the app and preserved across upgrades.
  EOS
end
