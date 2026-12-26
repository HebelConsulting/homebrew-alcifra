# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.85.0/apass-tool-0.85.0-linux-x64.tar.gz"
  version "0.85.0"
  sha256 "18c0c91cb5602cc0f8c92d4c1da508493fcc06ada43022bdc29cfc5d3e0cba44"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.85.0/apass-tool-0.85.0-osx-arm64.tar.gz"
      sha256 "72500a3eb63eeb1a9c76e2a287e25a39b5c2de7a6f4c558d00a917e6caf2b2d6"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.85.0/apass-tool-0.85.0-osx-x64.tar.gz"
      sha256 "fb41cf7cb2b524b4306231c0e82d0c4cfc65d577b493b9484715d9554479b32c"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
