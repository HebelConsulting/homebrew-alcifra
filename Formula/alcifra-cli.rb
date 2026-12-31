# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.88.0/alcifra-tool-0.88.0-linux-x64.tar.gz"
  version "0.88.0"
  sha256 "2b95e3676bf3141318f18e5994d0059d3a90ba521ecd1f3190b98acf70fb3d15"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.88.0/alcifra-tool-0.88.0-osx-arm64.tar.gz"
      sha256 "872a930dc71ea816ae926cda2255af1b35d76ea6a8172660077e4b44c4d31728"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.88.0/alcifra-tool-0.88.0-osx-x64.tar.gz"
      sha256 "76de9282bb65020c48b65f0168ca9541fb78aac36285342cf6d0fa9bcba4253d"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
