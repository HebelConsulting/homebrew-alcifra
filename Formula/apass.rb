# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.88.0/apass-tool-0.88.0-linux-x64.tar.gz"
  version "0.88.0"
  sha256 "ee0df6acc0576aeadf8beda5430ed51006776c5a156a1815b5817ff25c945089"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.88.0/apass-tool-0.88.0-osx-arm64.tar.gz"
      sha256 "85de1ac6cc67c46b71c266d8fa46eb0e810c313166c93d3ea49d42d821d31c23"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.88.0/apass-tool-0.88.0-osx-x64.tar.gz"
      sha256 "83642ffde8ac992f16b2ada6c31f5ab9681b97d4c15b02e0a43a1fd0c2a63d97"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
