# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.72.0/apass-tool-0.72.0-linux-x64.tar.gz"
  version "0.72.0"
  sha256 "1f9b372829177db51327f43603c343c86b0dd16437f28c7f4030309291781605"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.72.0/apass-tool-0.72.0-osx-arm64.tar.gz"
      sha256 "d80c58ab49e5cab9e9220661ac299eda835c54553fe2dc0b38e6868d692036f1"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.72.0/apass-tool-0.72.0-osx-x64.tar.gz"
      sha256 "e75e206fe034f4ad6a9bf0ed01429854d5cff894f912a5901f80c32dd91d7542"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
