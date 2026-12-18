class MacviewerHelper < Formula
  desc "Lightweight macOS helper for MacViewer iOS (window focus, live text, direct PTY)"
  homepage "https://github.com/chenruidong/ios-tools"
  url "https://github.com/chenruidong/ios-tools/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "e2d09cf6f021c564bf46097dcfd887c64763fdd80c5267ef7d18f9e1efdaba12"
  license "MIT"
  head "https://github.com/chenruidong/ios-tools.git", branch: "main"

  bottle do
    root_url "https://github.com/chenruidong/homebrew-tap/releases/download/bottles-macviewer-helper-1.4.0"
    sha256 arm64_tahoe:   "e29bb05886ef462f9d7f17bf2053ee181a448a1e3814d4d5969a8d3b8baca3f6"
    sha256 arm64_sequoia: "0eed45d1729f63e3038078e2f8fc4a9af44c863bab8c954a952da17067a2f79d"
  end

  depends_on :macos
  depends_on xcode: ["15.0", :build]

  def install
    cd "macviewer/Companion" do
      system "swift", "build", "--disable-sandbox", "-c", "release"
      libexec.install ".build/release/MacViewerCompanion"
    end
    libexec.install "macviewer/Companion/bin/macviewer-helper"
    chmod 0755, libexec/"macviewer-helper"

    (bin/"macviewer-helper").write <<~EOS
      #!/bin/bash
      export MACVIEWER_COMPANION_BIN="#{libexec}/MacViewerCompanion"
      exec "#{libexec}/macviewer-helper" "$@"
    EOS
    chmod 0755, bin/"macviewer-helper"
  end

  def caveats
    <<~EOS
      Run one-step setup (installs background helper, opens Accessibility Settings, and prints your iPhone link):
        macviewer-helper

      Check status or print your iOS link anytime:
        macviewer-helper status
        macviewer-helper link
    EOS
  end

  test do
    assert_match "MacViewerCompanion", shell_output("#{libexec}/MacViewerCompanion --version")
    assert_match "macviewer-helper", shell_output("#{bin}/macviewer-helper --version")
  end
end
