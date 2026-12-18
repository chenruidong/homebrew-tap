class MacviewerHelper < Formula
  desc "Lightweight macOS helper for MacViewer iOS (window focus, live text, direct PTY)"
  homepage "https://github.com/chenruidong/ios-tools"
  url "https://github.com/chenruidong/ios-tools/archive/refs/tags/v1.4.2.tar.gz"
  sha256 "8093e58939b591cfd771e394a8b59e9859030d1da539c6314eda170b563f2ff6"
  license "MIT"
  head "https://github.com/chenruidong/ios-tools.git", branch: "main"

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
