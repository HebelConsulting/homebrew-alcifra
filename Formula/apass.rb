# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.76.0/apass-tool-0.76.0-linux-x64.tar.gz"
  version "0.76.0"
  sha256 "ca912c585890de0e3248b2a1fb3847ccc48d1f2191c8ef1433aed6cbed4a946f"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.76.0/apass-tool-0.76.0-osx-arm64.tar.gz"
      sha256 "d709b17d65519db6beccfc513a6c1f1d53987ab551790f7054f49b8a66a9f51f"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.76.0/apass-tool-0.76.0-osx-x64.tar.gz"
      sha256 "c60be85a6ae654ffd1847fcc2f284b0906efb7d971d0f6c410cab74b5b45275e"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
