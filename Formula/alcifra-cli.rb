# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.76.0/alcifra-tool-0.76.0-linux-x64.tar.gz"
  version "0.76.0"
  sha256 "e98d75247306405c4f02246351c4c4105d91b477171f94baf30caad80ef6f209"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.76.0/alcifra-tool-0.76.0-osx-arm64.tar.gz"
      sha256 "942c1e1341cf49a82b0ae90d1e473ff9ee9e3f1e1e9256378d3e992a3f6406ed"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.76.0/alcifra-tool-0.76.0-osx-x64.tar.gz"
      sha256 "023ca32befc4b7a35315cfc33f8c125faf2be38269dbf08fcd311ee8e4d15cd5"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
