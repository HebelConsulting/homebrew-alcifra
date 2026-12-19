# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.78.0/apass-tool-0.78.0-linux-x64.tar.gz"
  version "0.78.0"
  sha256 "84ce716c95d661b066015de8644d9b75553e4c713996a599ccd5c3accbf3e1a0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.78.0/apass-tool-0.78.0-osx-arm64.tar.gz"
      sha256 "ebd647cf2e4be4d66fda98b798413e0521bb1a90117f95e27a6255601f1120b1"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.78.0/apass-tool-0.78.0-osx-x64.tar.gz"
      sha256 "0f71a0223387b0f29f6ba4143855acfccd76fceac3850f45fd42be8c7c749a36"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
