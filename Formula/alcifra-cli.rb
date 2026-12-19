# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.77.0/alcifra-tool-0.77.0-linux-x64.tar.gz"
  version "0.77.0"
  sha256 "0bf1ef1f632db13d560ab882efcc2ff10c68dab6ef3409048b37127a07d4da54"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.77.0/alcifra-tool-0.77.0-osx-arm64.tar.gz"
      sha256 "693ba261c7f05d59aa91f9bb45f509df264c1a531be5fc6a4a386915b977feb4"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.77.0/alcifra-tool-0.77.0-osx-x64.tar.gz"
      sha256 "68aaa7da37be5e15b0fd25263e10e8ba9c2b924483e44086ec0154011886d643"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
