cask "notepad" do
  version "1.5.1"
  sha256 "9cef621e2084239fd57ecd72168e59b948f0c104b5fb27d2fe3646c2d9b084f5"

  url "https://github.com/chenruidong/ios-tools/releases/download/notepad-v#{version}/Notepad-#{version}.dmg"
  name "Notepad"
  desc "Instant local-first scratchpad with CloudKit iCloud sync across macOS and iOS"
  homepage "https://github.com/chenruidong/ios-tools/tree/main/notepad"

  livecheck do
    url "https://github.com/chenruidong/ios-tools/releases"
    regex(%r{href=.*?/tag/notepad-v(\d+(?:\.\d+)+)["']}i)
  end

  depends_on macos: :sonoma

  app "Notepad.app"

  zap trash: [
    "~/Library/Containers/com.chenruidong.Notepad",
  ]
end
