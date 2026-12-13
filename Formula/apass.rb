# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.71.0/apass-tool-0.71.0-linux-x64.tar.gz"
  version "0.71.0"
  sha256 "9f102000dfb7f8e3728bdbb089e0b170f37e647257fd3e144f977c58162f59db"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.71.0/apass-tool-0.71.0-osx-arm64.tar.gz"
      sha256 "e6ffd4f15fb45cfeed82ed74c8b9bbbb425bea261dabe6ec3b2883905e77fa3c"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.71.0/apass-tool-0.71.0-osx-x64.tar.gz"
      sha256 "3dd89c2cf68ea82bb0450dbfb1d80328c9b29c95bb630425114d292c83877dce"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
