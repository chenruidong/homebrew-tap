cask "notepad" do
  version "1.5.0"
  sha256 "0b2501cae95abff28bf587a301c013a287566fc771f11dfc260c5cd67663843e"

  url "https://github.com/chenruidong/ios-tools/releases/download/notepad-v#{version}/Notepad-#{version}.dmg"
  name "Notepad"
  desc "Instant local-first scratchpad with CloudKit iCloud sync across macOS and iOS"
  homepage "https://github.com/chenruidong/ios-tools/tree/main/notepad"

  livecheck do
    url "https://github.com/chenruidong/ios-tools/releases"
    regex(%r{href=.*?/tag/notepad-v(\d+(?:\.\d+)+)["']}i)
  end

  depends_on macos: ">= :sonoma"

  app "Notepad.app"

  zap trash: [
    "~/Library/Containers/com.chenruidong.Notepad",
  ]
end
