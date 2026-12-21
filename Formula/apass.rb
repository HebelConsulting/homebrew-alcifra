# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.80.1/apass-tool-0.80.1-linux-x64.tar.gz"
  version "0.80.1"
  sha256 "dcd2170c4f6e994816f1b2123188d0501631d95a0ff7954a479fabed454c4ae6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.80.1/apass-tool-0.80.1-osx-arm64.tar.gz"
      sha256 "603df9f7b5c4e428b679dedfe27b9f4cda4ef8905f41c73511dc851f7745ebc9"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.80.1/apass-tool-0.80.1-osx-x64.tar.gz"
      sha256 "f0848ec1d76029c2c8526644c67071098ce0ce4ebbacf233733c1cc5bd94691f"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
