# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.1/alcifra-tool-0.87.1-linux-x64.tar.gz"
  version "0.87.1"
  sha256 "c19573ede0bfc2cc72388f3000f2fbd8ee7b6b5f7ccf6d4285fc66314c1bb786"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.1/alcifra-tool-0.87.1-osx-arm64.tar.gz"
      sha256 "d909c99cfad096d6beb9ce3b049c6bbfdb3acb966615fa41c9e2dbfa672e3889"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.1/alcifra-tool-0.87.1-osx-x64.tar.gz"
      sha256 "0c191b4fa83d49db7663b034a944ec193a47c7edd29f38fc78e625e8d9ff5839"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
