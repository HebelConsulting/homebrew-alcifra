# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.86.0/alcifra-tool-0.86.0-linux-x64.tar.gz"
  version "0.86.0"
  sha256 "87afdc5c7fafdc4ce7b251d9a2f7e5645669c42345255febaa009cc83d9d2343"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.86.0/alcifra-tool-0.86.0-osx-arm64.tar.gz"
      sha256 "945cc4c28f747401550a0b8d54ddc2c15fdea33984b42f2eb2f7fd9ba7684b57"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.86.0/alcifra-tool-0.86.0-osx-x64.tar.gz"
      sha256 "0d85b0ece847624cd057e46199dfccec3e11e415b33c37cd69fd227d28aaf41a"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
