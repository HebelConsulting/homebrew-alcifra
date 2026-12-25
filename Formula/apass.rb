# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.84.0/apass-tool-0.84.0-linux-x64.tar.gz"
  version "0.84.0"
  sha256 "3aceb2b445a94792ae227e6b5caa7821d1ced59f6f04893379f8e2739a88e3e3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.84.0/apass-tool-0.84.0-osx-arm64.tar.gz"
      sha256 "e1c8cd01cda5398e300d874d1b492ed71c5e2a1b18b1c8fb150073bdfc39a1ba"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.84.0/apass-tool-0.84.0-osx-x64.tar.gz"
      sha256 "843a88f696feceb09a7d84166aad8a6ca3bbac60bb4ecee47c85d0d936080069"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
