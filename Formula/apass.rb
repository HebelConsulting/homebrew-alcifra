# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.3/apass-tool-0.87.3-linux-x64.tar.gz"
  version "0.87.3"
  sha256 "f649d47505f60c8a61351d85654339418e2411b4c9bc4fd3b97be68c193f727e"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.3/apass-tool-0.87.3-osx-arm64.tar.gz"
      sha256 "8f19f1a5a606c59e72f1b9135a05400269e486023a58b6ea182cf5d4559d3960"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.3/apass-tool-0.87.3-osx-x64.tar.gz"
      sha256 "0b07b041f930bc5fcff2d5a261b98de48e2e7dfed2bf55593bae1e576174e77f"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
