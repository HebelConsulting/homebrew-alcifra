# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.85.0/alcifra-tool-0.85.0-linux-x64.tar.gz"
  version "0.85.0"
  sha256 "bcea61fdc115fc8452e76f74c46f16b9d4028a8d8158264127ac6866320d5745"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.85.0/alcifra-tool-0.85.0-osx-arm64.tar.gz"
      sha256 "352440b2b880b0045332aebca08dad502d2cc84a71c128a1c1e513aa125f2a1f"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.85.0/alcifra-tool-0.85.0-osx-x64.tar.gz"
      sha256 "3e0baf50491a9374d8bab186ae351818b92d1349c89305d4497757c2ce4b1d94"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
