class Liv < Formula
  include Language::Python::Virtualenv

  desc "Linked Interactive Visuals: interactive HTML presentations & browser editor"
  homepage "https://github.com/chenruidong/liv"
  url "https://github.com/chenruidong/liv/archive/refs/tags/v0.4.3.tar.gz"
  sha256 "34f0bf1671c042e819aebd06e12e1bfa487763a749c65da7bc9e19e71efff581"
  license "MIT"

  bottle do
    root_url "https://github.com/chenruidong/homebrew-tap/releases/download/bottles-liv-0.4.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "9446b52cab6c977952e2bac11356993b0f082a0652b457298d3c624cb0c99677"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3fceeefdffe9709f66f7516acc58651046aba6454a5fa2f33edbad327e5e1793"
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
        "  HOMEBREW_LIV_ALLOW_INTEL=1 brew install chenruidong/tap/liv",
      ]
      "#{lines.join("\n")}\n"
    end
  end

  depends_on "python-setuptools" => :build
  depends_on "pillow"
  depends_on "python@3.15"
  depends_on SupportedMacRequirement

  resource "ruamel-yaml" do
    url "https://files.pythonhosted.org/packages/c7/3b/ebda527b56beb90cb7652cb1c7e4f91f48649fbcd8d2eb2fb6e77cd3329b/ruamel_yaml-0.19.1.tar.gz"
    sha256 "53eb66cd27849eff968ebf8f0bf61f46cdac2da1d1f3576dd4ccee9b25c31993"
  end

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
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
