# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.73.0/apass-tool-0.73.0-linux-x64.tar.gz"
  version "0.73.0"
  sha256 "b4d06f6697dd31c6c3fa19386d19369b07f0e2acedc1d9938bafbe10a4947c50"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.73.0/apass-tool-0.73.0-osx-arm64.tar.gz"
      sha256 "a63fe55c1b88c7264330a1f7ed59b1bf4a2a443a30b58c115440b8e8137e294a"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.73.0/apass-tool-0.73.0-osx-x64.tar.gz"
      sha256 "ab69c768f3dba43865bf5fdb7a125fa1f11eb047f19f8c0ca7aafa447b2b7cf7"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
