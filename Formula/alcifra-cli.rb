# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/alcifra-tool-0.79.0-linux-x64.tar.gz"
  version "0.79.0"
  sha256 "93c3756ea234b246c07419ae8abd8e2fb77e73471df96829ad1ec050ee7bff2e"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/alcifra-tool-0.79.0-osx-arm64.tar.gz"
      sha256 "4ea980d962b538477331833594cc2053eb8b452bbf137e8dc56c66e41aea9f2a"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/alcifra-tool-0.79.0-osx-x64.tar.gz"
      sha256 "3c02cf683761b1e05f179ba714aa6aa922841d465ba2d4311dad27981d8ecb63"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
