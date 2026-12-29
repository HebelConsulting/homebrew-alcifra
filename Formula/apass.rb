# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.2/apass-tool-0.87.2-linux-x64.tar.gz"
  version "0.87.2"
  sha256 "03a83b91e97bde70ed4960e7d50282346bff75843e51c52a6c9fd9a5fd3aaa62"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.2/apass-tool-0.87.2-osx-arm64.tar.gz"
      sha256 "3426093ea97e6d78f787f3bc3cc3ab55b0e76521a5c2e0377a5efd015d28c170"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.87.2/apass-tool-0.87.2-osx-x64.tar.gz"
      sha256 "34ed2e3729b62a133c4d4749b84a10e3d6541df2f1dc1057202b6a7f2bf3902b"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
