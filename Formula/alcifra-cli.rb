# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.78.0/alcifra-tool-0.78.0-linux-x64.tar.gz"
  version "0.78.0"
  sha256 "84ad062ccdf10adeb68347f954b7c87cbea2574047966ff25f74698899863b4c"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.78.0/alcifra-tool-0.78.0-osx-arm64.tar.gz"
      sha256 "3fb15aa094db0a8987832afd05629ce70d19238632f83fac4222610dc76af826"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.78.0/alcifra-tool-0.78.0-osx-x64.tar.gz"
      sha256 "b5abef23c4f6da14ab3734cd67c3a80b4b6151c810159255e6b9dd85098a2f59"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
