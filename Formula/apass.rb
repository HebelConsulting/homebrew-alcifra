# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.5/apass-tool-0.87.5-linux-x64.tar.gz"
  version "0.87.5"
  sha256 "3ef01eeabe95507797c9b48f624e10574766cc06d68f42c6f938ef1b41cdb041"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.5/apass-tool-0.87.5-osx-arm64.tar.gz"
      sha256 "ba6e13a6847e52c868a955156e9c4da97903021dbbecb6b54f335fcaa72db442"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.5/apass-tool-0.87.5-osx-x64.tar.gz"
      sha256 "4299bd0df6b9a75cf7fe9922cdf83bd51d4a2c75d3e65a16c2a91c68472c20d2"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
