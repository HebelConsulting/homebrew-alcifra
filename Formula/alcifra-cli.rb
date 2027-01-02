# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.1/alcifra-tool-0.89.1-linux-x64.tar.gz"
  version "0.89.1"
  sha256 "b0757be0c730a7b9739f22d0ac8c1bfd26dd0c7a86cc89c098bae70b6be496d7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.1/alcifra-tool-0.89.1-osx-arm64.tar.gz"
      sha256 "ae32cee1dc26b4d44b34869ac8f09152760e8189f1b21ea34346329bdc0e9d42"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.1/alcifra-tool-0.89.1-osx-x64.tar.gz"
      sha256 "9bc2653a109ecfb7435075eca75da57ba9b3148cef81cca704e60255ce309ed9"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
