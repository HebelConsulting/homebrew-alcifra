# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.2/alcifra-tool-0.87.2-linux-x64.tar.gz"
  version "0.87.2"
  sha256 "33f1ba6ec8da11054779192754386a26c7f62c4d4c461f10090991fbf7e4e4e0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.2/alcifra-tool-0.87.2-osx-arm64.tar.gz"
      sha256 "e3294b627c3afac5c4e2dd8a7be7a2cbb19ee62b6da9c60943359618cb543f5a"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.2/alcifra-tool-0.87.2-osx-x64.tar.gz"
      sha256 "24ff514f8764cd0880ae03820b3d87a003d4ad218f04227077291968e4b4d8e7"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
