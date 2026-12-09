class LivBeta < Formula
  include Language::Python::Virtualenv

  desc "Linked Interactive Visuals (beta/dev): interactive HTML presentations & browser editor"
  homepage "https://github.com/chenruidong/liv"
  url "https://github.com/chenruidong/liv/archive/refs/tags/beta-0.4.0b1.tar.gz"
  version "0.4.0b1"
  sha256 "3e446cb07930996d3b6f65ff0ed1b48bd00270bf7b089a4a85424ad3bc52fe04"
  license "MIT"
  head "https://github.com/chenruidong/liv.git", branch: "beta"

  bottle do
    root_url "https://github.com/chenruidong/homebrew-tap/releases/download/bottles-liv-beta-0.4.0b1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "949005de9516a52e1c598656b921ef96a078809691cfec5a11fe600be2a2d1bd"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "2f99a91af70cc0f76ac8d1e93e9e9a7a6e4273a9c7981de15348fb5108229f09"
  end

  class SupportedMacRequirement < Requirement
    fatal true

    satisfy(build_env: false) do
      !OS.mac? || !Hardware::CPU.intel? || ENV["HOMEBREW_LIV_ALLOW_INTEL"] == "1"
    end

    def display_s
      "Apple Silicon Mac (or HOMEBREW_LIV_ALLOW_INTEL=1)"
    end

    def uv_installed?
      return true if which("uv")

      [
        Pathname.new(Dir.home)/".local/bin/uv",
        Pathname.new(Dir.home)/".cargo/bin/uv",
        HOMEBREW_PREFIX/"bin/uv",
      ].any?(&:executable?)
    end

    def message
      lines = [
        "Warning: You are on an Intel Mac.",
        "Homebrew on Intel macOS has known issues that can be solved, but are annoying.",
        "The preferred way to install liv is via uv or pip:",
      ]
      unless uv_installed?
        lines << "  # Verify uv is installed (installs uv if missing):"
        lines << "  command -v uv >/dev/null || " \
                 '{ curl -LsSf https://astral.sh/uv/install.sh | sh && export PATH="$HOME/.local/bin:$PATH"; }'
      end
      lines += [
        "  uv tool install liv-slides",
        "  # or: pip install liv-slides",
        "",
        "To proceed with Homebrew anyway:",
        "  HOMEBREW_LIV_ALLOW_INTEL=1 brew install chenruidong/tap/liv-beta",
      ]
      "#{lines.join("\n")}\n"
    end
  end

  depends_on "python-setuptools" => :build
  depends_on "pillow"
  depends_on "python@3.15"
  depends_on SupportedMacRequirement

  conflicts_with "liv", because: "both install the liv binary"

  resource "ruamel-yaml" do
    url "https://files.pythonhosted.org/packages/c7/3b/ebda527b56beb90cb7652cb1c7e4f91f48649fbcd8d2eb2fb6e77cd3329b/ruamel_yaml-0.19.1.tar.gz"
    sha256 "53eb66cd27849eff968ebf8f0bf61f46cdac2da1d1f3576dd4ccee9b25c31993"
  end

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      This is the beta/dev build of liv. To switch back to stable:
        brew uninstall liv-beta && brew install chenruidong/tap/liv

      To register macOS Finder "Open With -> Liv" for .html presentations:
        liv install-app

      Optional smartphone remote, laser pointer & relay (Phone To Remote):
        brew install chenruidong/tap/ptr
    EOS
  end

  test do
    assert_match "Liv is vivid", shell_output("#{bin}/liv --version")
    assert_equal "Liv is vivid", shell_output("#{bin}/liv vivid").strip
    system bin/"liv", "new", testpath/"demo.html", "--title", "Homebrew Smoke"
    assert_path_exists testpath/"demo.html"
    assert_match 'data-liv="2"', (testpath/"demo.html").read
    system bin/"liv", "check", testpath/"demo.html"
  end
end
