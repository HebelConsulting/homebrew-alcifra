# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/apass-tool-0.79.0-linux-x64.tar.gz"
  version "0.79.0"
  sha256 "d93c05eb3187520702bd173435de1c667873d03709721ce1be4b5dbff7446b4e"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/apass-tool-0.79.0-osx-arm64.tar.gz"
      sha256 "7a0f4339de2fd85acfdb8f44f4e8f627774d96840c88bd8ad1c87e1fef720034"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.79.0/apass-tool-0.79.0-osx-x64.tar.gz"
      sha256 "3b3f05188d1a59909260459e73b5e7d98f66764ad8a39d2c66bb2a8836a8f3be"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
