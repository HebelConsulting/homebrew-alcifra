# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/alcifra-tool-0.79.0-linux-x64.tar.gz"
  version "0.79.0"
  sha256 "b336741f755fd3e87a813c13649c96bedf47380e835632c32e89e6a21f9d9e5f"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/alcifra-tool-0.79.0-osx-arm64.tar.gz"
      sha256 "ce41929f115bae828f32ead7bef1d034898619819739917977e9fa1c7b6dba4f"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/alcifra-tool-0.79.0-osx-x64.tar.gz"
      sha256 "e207935e15603981046eeb368eda62486b1a49c9d2d2503be3da2eac872e6cf5"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
