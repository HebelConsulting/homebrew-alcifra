# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.75.0/apass-tool-0.75.0-linux-x64.tar.gz"
  version "0.75.0"
  sha256 "b49979c41c9dab62884e905979ec922cca1d766a7247e744881e95a06d0bd901"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.75.0/apass-tool-0.75.0-osx-arm64.tar.gz"
      sha256 "57697ebdac87a58476e85d50558ff4f486502bbd0f45073b9933c9988dba93b6"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.75.0/apass-tool-0.75.0-osx-x64.tar.gz"
      sha256 "d686a342e8a346d4a59cceffa3cb5498d34347c2456c6417908397430d20c41c"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
