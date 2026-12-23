# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.81.0/alcifra-tool-0.81.0-linux-x64.tar.gz"
  version "0.81.0"
  sha256 "d7905a8b3d08c9b0644dab3edd0ef07069cb7d02928f5c29eaa96d631907c88d"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.81.0/alcifra-tool-0.81.0-osx-arm64.tar.gz"
      sha256 "e599d23448382fddeb32a39d3c531bdb215c5043325ebd2622b8c1423f1c8d4a"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.81.0/alcifra-tool-0.81.0-osx-x64.tar.gz"
      sha256 "1b53d92ddb1876e48884cd28e6b91781d20c928c959f7a6706c1d421d32d3db7"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
