# Rendered by scripts/publish.sh from packaging/tap/alcifra-cli.rb.tpl — edit the template, never this file.
class AlcifraCli < Formula
  desc "Administrative CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.80.1/alcifra-tool-0.80.1-linux-x64.tar.gz"
  version "0.80.1"
  sha256 "7bd46257d9f61a404c2426fd16a9d8ddabbce6740c214fcc5b0a0d6c9799f596"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.80.1/alcifra-tool-0.80.1-osx-arm64.tar.gz"
      sha256 "26847054c8e8bd2ef1c2ded9601c58fe5f22b834ccddb4b274aa78e5c534b2ab"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.80.1/alcifra-tool-0.80.1-osx-x64.tar.gz"
      sha256 "dccb73be6dbe04c1f6bf4631fc4fa30aedff53a5876d888acf5eea3d160ee8b5"
    end
  end

  def install
    bin.install "alcifra"
  end

  test do
    system "#{bin}/alcifra", "--help"
  end
end
