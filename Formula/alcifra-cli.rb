# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.4/alcifra-tool-0.87.4-linux-x64.tar.gz"
  version "0.87.4"
  sha256 "5f995a16add03f6efa3f72b1815d52b1f39998c1a71d04f1a3d7e9b36825540f"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.4/alcifra-tool-0.87.4-osx-arm64.tar.gz"
      sha256 "735dcd0a5de41da5aa8890b75efe35eb30322e5229af364896a35d935ddc2fa9"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.4/alcifra-tool-0.87.4-osx-x64.tar.gz"
      sha256 "a1c4216aa5fcdee077633bd0cdbb0f0c36caa53853c871df66358c0665e7dbaa"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
