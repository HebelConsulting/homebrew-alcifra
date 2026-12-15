# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.74.0/alcifra-tool-0.74.0-linux-x64.tar.gz"
  version "0.74.0"
  sha256 "2531cc296dd63f55941a07a9e7591e354131810054a3b648db9c75e316a59c39"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.74.0/alcifra-tool-0.74.0-osx-arm64.tar.gz"
      sha256 "45fe061e2cdae3c89273b98fdc75f2b83f58ca177f1b47e958d977eaec36b53f"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.74.0/alcifra-tool-0.74.0-osx-x64.tar.gz"
      sha256 "d2582c0fc1664c209b3e66a1865ae69120fdba34441720a2aa638a7c0755d9d8"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
