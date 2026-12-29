# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.3/alcifra-tool-0.87.3-linux-x64.tar.gz"
  version "0.87.3"
  sha256 "c863f294086a40ecb3ddc0750d65052b7e49f1cb1dc062b4ab423850c69b7165"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.3/alcifra-tool-0.87.3-osx-arm64.tar.gz"
      sha256 "41be58b286d7317c0a61a9448324bd056263088463146040c4d5c2bb6f82ead4"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.3/alcifra-tool-0.87.3-osx-x64.tar.gz"
      sha256 "4be274f68f2bf319d3533c9b1a9da42f60f0d6de832221afb42df107b8b2a10a"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
