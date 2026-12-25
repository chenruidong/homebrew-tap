cask "phantastic" do
  version "1.0.0"
  sha256 "a283d162fc446ed66fdfbc112fbb083b82b0437a089c19a809e2227eda190c12"

  url "https://github.com/chenruidong/phantastic-reader/releases/download/v#{version}/Phantastic-#{version}.dmg"
  name "Phantastic"
  desc "Book reader that draws what the words describe, for people with aphantasia"
  homepage "https://github.com/chenruidong/phantastic-reader"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: "node"
  depends_on macos: :sequoia

  app "Phantastic.app"

  # The background helper sees an upgrade by itself. This signal is sent only when the app is uninstalled.
  uninstall quit:   "com.chenruidong.PhantasticReader",
            signal: ["USR2", "com.chenruidong.PhantasticReader.helper"]

  zap trash: [
    "~/Library/Application Support/Phantastic",
    "~/Library/Caches/com.chenruidong.PhantasticReader",
    "~/Library/HTTPStorages/com.chenruidong.PhantasticReader",
    "~/Library/Logs/Phantastic",
    "~/Library/Preferences/com.chenruidong.PhantasticReader.plist",
    "~/Library/WebKit/com.chenruidong.PhantasticReader",
  ]

  caveats <<~EOS
    Books can be read right away. To draw pictures, Phantastic needs one of these, signed in:
    Codex, Antigravity or Claude Code. The app says how if none is ready.

    Your books and pictures are kept in ~/Library/Application Support/Phantastic.
    Upgrading and uninstalling leave them there. Uninstalling with --zap moves them to the Trash.
  EOS
end
