# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.5/alcifra-tool-0.87.5-linux-x64.tar.gz"
  version "0.87.5"
  sha256 "88230f07f53b96fdcf68ace1808d34d62478da90a59ec9f76f81e7ffdd6fde36"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.5/alcifra-tool-0.87.5-osx-arm64.tar.gz"
      sha256 "8d6ed21e0a9679cf337691448697fb525b7f43a17e2db9f49a7f381efa7039af"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.5/alcifra-tool-0.87.5-osx-x64.tar.gz"
      sha256 "a35b1da58bef25c40385d9aa8bf1b8aa47cd226ae202a424b4ec4795650fe4ab"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
