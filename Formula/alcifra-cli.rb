# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.73.0/alcifra-tool-0.73.0-linux-x64.tar.gz"
  version "0.73.0"
  sha256 "fbc97674a88edc9f6ea448484fe540dc158e0f95d739972c8816ae29ffc83507"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.73.0/alcifra-tool-0.73.0-osx-arm64.tar.gz"
      sha256 "a078261b74af1ab65d566b59f0f88aa2fca8f0bb480b22596568f3e167e66a4a"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.73.0/alcifra-tool-0.73.0-osx-x64.tar.gz"
      sha256 "a9d3a17f1f4f0ce0d42f742c7274617af8e3b79d5fce51c75e1e516f69e59340"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
