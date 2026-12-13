# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.72.0/alcifra-tool-0.72.0-linux-x64.tar.gz"
  version "0.72.0"
  sha256 "6ebc3603c8cebc32906613c27ad1264fffb83146f072573638bbbeae43e9d91d"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.72.0/alcifra-tool-0.72.0-osx-arm64.tar.gz"
      sha256 "f914530d3aa056fcbb28488c2021565bce75aecbe5a4692e69b378daa69edf4d"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.72.0/alcifra-tool-0.72.0-osx-x64.tar.gz"
      sha256 "0c9d2ddd3bf168b444289f0c622b1654d26c57ca2383db7d195351de82445f4e"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
