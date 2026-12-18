class MacviewerHelper < Formula
  desc "Lightweight macOS helper for MacViewer iOS (window focus, live text, direct PTY)"
  homepage "https://github.com/chenruidong/ios-tools"
  url "https://github.com/chenruidong/ios-tools/archive/refs/tags/macviewer-v1.4.2.tar.gz"
  version "1.4.2"
  sha256 "1f60ea1a553d9dc56186320e3b27e16e5d4967bd1c04a9d0c36f90de5fddbf59"
  license "MIT"
  head "https://github.com/chenruidong/ios-tools.git", branch: "main"

  bottle do
    root_url "https://github.com/chenruidong/homebrew-tap/releases/download/bottles-macviewer-helper-1.4.2"
    sha256 arm64_tahoe:   "1a6502942b6600a7502806b9cf3a10c247987b101f73eb427c385f4712db94bf"
    sha256 arm64_sequoia: "229c6f01472789c3fa19db58357a8e33a0f0f0e27368a97a72a67c163454d38c"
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
