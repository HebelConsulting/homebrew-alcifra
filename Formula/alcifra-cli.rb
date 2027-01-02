# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.0/alcifra-tool-0.89.0-linux-x64.tar.gz"
  version "0.89.0"
  sha256 "b5fa9face358a43e0b64a43a69c91764a766b9437740c6a5e9846b3e0974211e"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.0/alcifra-tool-0.89.0-osx-arm64.tar.gz"
      sha256 "ffe17a032b707bc712f4301cdf7051f494e8a6878ed6654b294d1e6469820592"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.0/alcifra-tool-0.89.0-osx-x64.tar.gz"
      sha256 "58786e8470a0a3c25d659f63f276c545bcf49072f1b155ff39056d9bc63e6dd3"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
