# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.75.0/alcifra-tool-0.75.0-linux-x64.tar.gz"
  version "0.75.0"
  sha256 "2df31d32bd8b27999a1a3d1eb49c1b74d86eef8d2fd50206f85367020477eab3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.75.0/alcifra-tool-0.75.0-osx-arm64.tar.gz"
      sha256 "f54fa0bcafbb9809eddf89214117b63be556da1c0597c90a8d2d0bdf6c719425"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.75.0/alcifra-tool-0.75.0-osx-x64.tar.gz"
      sha256 "787f0245a3dee5052b819b4b00994e952c21d14671ed3b73545bc2d36a4bd0fe"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
