cask "two-of-coins-studio" do
  version "3.6.0"
  sha256 "29c1f5be4788926acd2b3a1c252527fdff3f61230285b827510829ac7eb38f08"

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
