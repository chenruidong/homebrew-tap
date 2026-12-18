class MacviewerHelper < Formula
  desc "Lightweight macOS helper for MacViewer iOS (window focus, live text, direct PTY)"
  homepage "https://github.com/chenruidong/ios-tools"
  url "https://github.com/chenruidong/ios-tools/archive/refs/tags/v1.4.1.tar.gz"
  sha256 "8a6eea5f7fe05ef4307ad7bb66fa20c75be0e385a49d5de8ef8dd2ad3c6b7160"
  license "MIT"
  head "https://github.com/chenruidong/ios-tools.git", branch: "main"

  bottle do
    root_url "https://github.com/chenruidong/homebrew-tap/releases/download/bottles-macviewer-helper-1.4.1"
    sha256 arm64_tahoe:   "edbdecea1af5f6f22cf0c580b6928a4343099d1ff0fa44988f18639420bbdd19"
    sha256 arm64_sequoia: "736729ff81de2235f43df66d1e23e8ac25f59461d8b6419dc460a54db440be52"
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
