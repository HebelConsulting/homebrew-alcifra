# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.1/apass-tool-0.89.1-linux-x64.tar.gz"
  version "0.89.1"
  sha256 "3c5d438a4486f2e6db12e2c4cd713910323eb984e215940f79ab83637a3f4384"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.1/apass-tool-0.89.1-osx-arm64.tar.gz"
      sha256 "d423267564cd5da7a48586bf90f1290d9d0d57c1dba507ceb6cf8921d6954577"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.1/apass-tool-0.89.1-osx-x64.tar.gz"
      sha256 "542882941b013760177c14f4bd8fce88a171b4d2f464f9f8126a73fac83929dc"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
