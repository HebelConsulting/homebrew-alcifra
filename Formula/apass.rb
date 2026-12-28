# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.0/apass-tool-0.87.0-linux-x64.tar.gz"
  version "0.87.0"
  sha256 "488fbe0484908c8fe642b7150888c4e76648a061532a79cecaeb9a7992b88480"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.0/apass-tool-0.87.0-osx-arm64.tar.gz"
      sha256 "f1f787b1f96b93f00691b35fcf44cb8192ab00e2285802fc1dfe2cb6e8cca1f1"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.0/apass-tool-0.87.0-osx-x64.tar.gz"
      sha256 "5209410ecdd93cfd6720d20f3816d9022f0c6d27dcd355d1591d75a152922908"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
