# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.83.0/apass-tool-0.83.0-linux-x64.tar.gz"
  version "0.83.0"
  sha256 "32e0296f268c1f7407ff7569e2d718bcce910a555c48ecc7a3c0078aceda5403"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.83.0/apass-tool-0.83.0-osx-arm64.tar.gz"
      sha256 "91e81886b863f39d0b19d37376e5d95904223fd830ac3ec4f2703a42fef49b9a"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.83.0/apass-tool-0.83.0-osx-x64.tar.gz"
      sha256 "99be45942508e5945042c082358365f0c120967c911651eb00999532a2ae46c5"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
