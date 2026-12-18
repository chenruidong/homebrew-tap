class MacviewerHelper < Formula
  desc "Lightweight macOS helper for MacViewer iOS (window focus, live text, direct PTY)"
  homepage "https://github.com/chenruidong/ios-tools"
  url "https://github.com/chenruidong/ios-tools/archive/refs/tags/macviewer-v1.5.0.tar.gz"
  version "1.5.0"
  sha256 "3a808ec4812af87fe06f35d7fc9374931131a762539c3a7c71082c2a3c15089b"
  license "MIT"
  head "https://github.com/chenruidong/ios-tools.git", branch: "main"

  bottle do
    root_url "https://github.com/chenruidong/homebrew-tap/releases/download/bottles-macviewer-helper-1.5.0"
    sha256 arm64_tahoe:   "ec1f4a50bdbaa4159635dfb738db265ddbee546adda6195d47a7f767c9e08e70"
    sha256 arm64_sequoia: "10225152b50f6985a3ca2ac0d355bd4325bccac16345923198e1b78c608b7e7a"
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
