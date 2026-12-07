class Liv < Formula
  include Language::Python::Virtualenv

  desc "Linked Interactive Visuals: interactive HTML presentations & browser editor"
  homepage "https://github.com/chenruidong/liv"
  url "https://github.com/chenruidong/liv/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "6d88cb2ab88fa52a98890fef2a1e08a9472bbc0477a4d0d6a54fc58a85a77bff"
  license "MIT"

  depends_on "python-setuptools" => :build
  depends_on "pillow"
  depends_on "python@3.14"

  resource "ruamel.yaml" do
    url "https://files.pythonhosted.org/packages/c7/3b/ebda527b56beb90cb7652cb1c7e4f91f48649fbcd8d2eb2fb6e77cd3329b/ruamel_yaml-0.19.1.tar.gz"
    sha256 "53eb66cd27849eff968ebf8f0bf61f46cdac2da1d1f3576dd4ccee9b25c31993"
  end

  def install
    venv = virtualenv_create(libexec, "python3.14", system_site_packages: true)
    venv.pip_install resources
    venv.pip_install_and_link(buildpath, build_isolation: false)
  end

  def caveats
    <<~EOS
      To register macOS Finder "Open With -> Liv" for .html presentations:
        liv install-app
    EOS
  end

  test do
    assert_match "Liv is vivid", shell_output("#{bin}/liv --version")
    assert_equal "Liv is vivid", shell_output("#{bin}/liv vivid").strip
    system bin/"liv", "new", testpath/"demo.html", "--title", "Homebrew Smoke"
    assert_predicate testpath/"demo.html", :exist?
    assert_match 'data-liv="2"', (testpath/"demo.html").read
    system bin/"liv", "check", testpath/"demo.html"
  end
end
