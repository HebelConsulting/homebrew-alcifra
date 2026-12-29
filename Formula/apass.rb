# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.1/apass-tool-0.87.1-linux-x64.tar.gz"
  version "0.87.1"
  sha256 "398fd459bd6fd47595b1dd57ff3301bd1ef8280a979ce2eef5753d2d45decb93"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.1/apass-tool-0.87.1-osx-arm64.tar.gz"
      sha256 "437af5d9cd2f3e6ab294b2fcf2b948f31111ab3c667a2ce9bd8d01de30e35ec8"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.1/apass-tool-0.87.1-osx-x64.tar.gz"
      sha256 "bb0952c82452a515414d6ca83b1a90ec008dcc63327510a4a364083bb55b0147"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
