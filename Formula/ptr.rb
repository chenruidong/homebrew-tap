class Ptr < Formula
  desc "Phone To Remote (pointer): smartphone laser pointer & relay for HTML slides"
  homepage "https://github.com/chenruidong/ptr"
  url "https://github.com/chenruidong/ptr/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5ada94652d7960df4dd3dc44c075679ea9877c116e785fd151d10fd19d32c38b"
  license "MIT"
  head "https://github.com/chenruidong/ptr.git", branch: "main"

  bottle do
    root_url "https://github.com/chenruidong/homebrew-tap/releases/download/bottles-ptr-0.1.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "b323d65653f35ad37eb0ddc38bc0fa8c3f633b69dd7c096c49dcb5fc6abdef83"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5ccc7d87fddb4387b84170862bcb9f2c3d3c9644c7f8a05d199cb93cd5d13f7d"
  end

  depends_on "node"

  def install
    libexec.install "config.mjs", "export.mjs", "pwa.mjs", "remote.js", "server.mjs", "LICENSE"
    (libexec/"bin").install "bin/ptr.mjs"
    (libexec/"cloudflare-worker").install "cloudflare-worker/worker.js",
                                          "cloudflare-worker/join.html",
                                          "cloudflare-worker/wrangler.toml"
    (libexec/"decks").install "decks/starter.html" if (buildpath/"decks/starter.html").exist?

    pkgshare.install_symlink libexec/"remote.js"
    pkgshare.install_symlink libexec/"LICENSE"

    (bin/"ptr").write <<~EOS
      #!/bin/bash
      exec "#{formula_opt_bin("node")}/node" "#{libexec}/bin/ptr.mjs" "$@"
    EOS
    chmod 0755, bin/"ptr"
  end

  service do
    run [opt_bin/"ptr", "serve"]
    keep_alive true
    working_dir var/"ptr"
    log_path var/"log/ptr.log"
    error_log_path var/"log/ptr.log"
  end

  def caveats
    <<~EOS
      Configure your persistent presenter key and relay URL (shared with liv):
        ptr init --backup https://slides-remote.<you>.workers.dev
        ptr deploy --secret
        ptr setup

      To run a local Tailscale Funnel relay in the background:
        brew services start ptr
        tailscale funnel --https=10000 8787
    EOS
  end

  test do
    assert_match "Phone To Remote", shell_output("#{bin}/ptr --version")
    key = shell_output("#{bin}/ptr key").strip
    assert_match(/^srk_/, key)
    assert_equal (libexec/"remote.js").to_s, shell_output("#{bin}/ptr path").strip

    (testpath/"demo.html").write <<~HTML
      <!doctype html><html><body><div id="stage"></div><script src="/remote.js"></script></body></html>
    HTML
    system bin/"ptr", "export", testpath/"demo.html", "--public", "--offline-only", "-o", testpath/"public.html"
    assert_path_exists testpath/"public.html"
    assert_match '"publicMode":true', (testpath/"public.html").read
  end
end
