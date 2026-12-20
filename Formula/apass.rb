# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/apass-tool-0.79.0-linux-x64.tar.gz"
  version "0.79.0"
  sha256 "67d86ab5b85904773de377d95de8dc19d62e2126cd57e57150b3d2539ebf5936"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/apass-tool-0.79.0-osx-arm64.tar.gz"
      sha256 "f87d1d05b9ac74955a0d1eca5b4a83f181354dd39e4f31b749cf1b45a93fcbbc"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/apass-tool-0.79.0-osx-x64.tar.gz"
      sha256 "cf9c6a2410bb3d6b4bb124b0d4a637980f8fa792908ed3413b60db55a272fb00"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
