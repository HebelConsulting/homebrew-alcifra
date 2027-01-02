# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.0/apass-tool-0.89.0-linux-x64.tar.gz"
  version "0.89.0"
  sha256 "945015adf9f48f8c1603b391b43316e3de7d1456238f591b0ec97395ac8d6534"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.0/apass-tool-0.89.0-osx-arm64.tar.gz"
      sha256 "dc15ca689bdb224eb2d0a0c0318756433405a0901c7b0ce6fa744a75bd2d1450"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.89.0/apass-tool-0.89.0-osx-x64.tar.gz"
      sha256 "b4c67be44bc27e17dfa790f4f9738f05612c050d837cae38c2be330717e3b3bd"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
