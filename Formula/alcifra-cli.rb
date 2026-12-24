# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.82.0/alcifra-tool-0.82.0-linux-x64.tar.gz"
  version "0.82.0"
  sha256 "e5b6482643aa150323ae7a230e2302bdd1cfbdbb965fec928fda2db9897d55e9"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.82.0/alcifra-tool-0.82.0-osx-arm64.tar.gz"
      sha256 "16e775a86edabccb85d280611fba7e92f6400b6a53c4d892ddde564c01f9729c"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.82.0/alcifra-tool-0.82.0-osx-x64.tar.gz"
      sha256 "e56ae3b06d375cf88412d3477d85a7451e1c68284d2f03bcf3bcbe267478dfe8"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
