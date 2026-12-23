# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.81.0/apass-tool-0.81.0-linux-x64.tar.gz"
  version "0.81.0"
  sha256 "fb32c1242ace71aa6887a54c752940b5c4913002cb9173dd5da4a857e6cd5ab9"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.81.0/apass-tool-0.81.0-osx-arm64.tar.gz"
      sha256 "0c3702c61caac1b0a92450160700b5cc9e8e6e341d4364b3721b654ec8017389"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.81.0/apass-tool-0.81.0-osx-x64.tar.gz"
      sha256 "22efd4c3de9ead1bf6dc8bcc672eb35530a1b0b331b8687e4dacb40bebd11032"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
