class Liv < Formula
  include Language::Python::Virtualenv

  desc "Linked Interactive Visuals: interactive HTML presentations & browser editor"
  homepage "https://github.com/chenruidong/liv"
  url "https://github.com/chenruidong/liv/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "c30c457153e46f2a827598f1a5aa1df16eaacea426a443d787dd9fac2829c315"
  license "MIT"

  bottle do
    root_url "https://github.com/chenruidong/homebrew-tap/releases/download/bottles-liv-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "e046afd09644104a2ea10ce343cf2307fb141d5a3e3e94e39245750b39b817e3"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "a5b5aeed59e19021c31e06604cc965501606146f2e1e0e50a3a23f31e05dcb45"
  end

  depends_on "python-setuptools" => :build
  depends_on "pillow"
  depends_on "python@3.15"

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
