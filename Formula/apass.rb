# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.82.0/apass-tool-0.82.0-linux-x64.tar.gz"
  version "0.82.0"
  sha256 "891e150806524aae6f09b41497b40c895ebddc4e66f9af37ec22a99438400db7"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.82.0/apass-tool-0.82.0-osx-arm64.tar.gz"
      sha256 "b3e1e8f7b9de82196162bb6a578416e825acfbbc5e9072e5a974643b624e4dde"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.82.0/apass-tool-0.82.0-osx-x64.tar.gz"
      sha256 "294a599c4aad09478561480b0b94ebb65bcc61a205a77f9d9a25ab27110f1eb5"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
