# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.77.0/apass-tool-0.77.0-linux-x64.tar.gz"
  version "0.77.0"
  sha256 "5d9578ff82b202695b25049aa53dcf426110294c3d0d5d35e12d27c7d56cc53d"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.77.0/apass-tool-0.77.0-osx-arm64.tar.gz"
      sha256 "663f2100225b7778b3fda17c46472071d2c1a96ac928c594ea417dd6930bc16a"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.77.0/apass-tool-0.77.0-osx-x64.tar.gz"
      sha256 "00f82048d40c7685f89209135a3fd677aa8c2ad2666ce6589416e5acf46340c8"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
