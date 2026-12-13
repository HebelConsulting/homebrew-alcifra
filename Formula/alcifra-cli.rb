# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.71.0/alcifra-tool-0.71.0-linux-x64.tar.gz"
  version "0.71.0"
  sha256 "4c126d929c0b29aa2259e5cd224aefa0fc1e0798ad3bef19040ec76c7d1fb013"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.71.0/alcifra-tool-0.71.0-osx-arm64.tar.gz"
      sha256 "39eec65a3bea82a02a0bafd566b382702364cd15ef04370aaf0935da11a03bf9"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.71.0/alcifra-tool-0.71.0-osx-x64.tar.gz"
      sha256 "b5c766b3a8418a7802d87283b2702f0b7b0ad28e492e5219bae0fb09020fd7b9"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
