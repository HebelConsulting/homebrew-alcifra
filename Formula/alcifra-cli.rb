# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.84.0/alcifra-tool-0.84.0-linux-x64.tar.gz"
  version "0.84.0"
  sha256 "cac62dbe0837ab78af429692999e2a7fe42856cfda28460d51dddb4b7129759c"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.84.0/alcifra-tool-0.84.0-osx-arm64.tar.gz"
      sha256 "afa82168f3531c593e6da95df6e999247ac9862ced40dafee4f7072423ad89e5"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.84.0/alcifra-tool-0.84.0-osx-x64.tar.gz"
      sha256 "82bcda2dc5555e40dee266265e491238052d245fbff4bd2239d1550ea06cd852"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
