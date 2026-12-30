# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.4/apass-tool-0.87.4-linux-x64.tar.gz"
  version "0.87.4"
  sha256 "aa0d98274b2b1d84dc1f2620a7c5595172c15f0c5c0b2aea7efe388bcc0a14cf"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.4/apass-tool-0.87.4-osx-arm64.tar.gz"
      sha256 "1ae0b62ec0b8b142850a9c46059701e06e3a3d46525a00b8cac80d5fbadc8fc1"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.4/apass-tool-0.87.4-osx-x64.tar.gz"
      sha256 "76057fab75f6485943651060b68d7e6936eb5bf6c114e6960367e0a21970aa0e"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
