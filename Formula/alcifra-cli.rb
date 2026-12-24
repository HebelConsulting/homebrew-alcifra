# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.83.0/alcifra-tool-0.83.0-linux-x64.tar.gz"
  version "0.83.0"
  sha256 "97b1677f422267d3b016cb01eec7fb55b3ef2dc34086110b624f990fb2eb1f55"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.83.0/alcifra-tool-0.83.0-osx-arm64.tar.gz"
      sha256 "e30382d54ece7c62019da1a843ddb909d07a773b385759d467b4a56f37ff6603"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.83.0/alcifra-tool-0.83.0-osx-x64.tar.gz"
      sha256 "9e13ab8bd64b75d7e4679f414d861dbe5c24f5d28e959b44731c817329b38c98"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
