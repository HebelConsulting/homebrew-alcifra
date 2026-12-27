# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.86.0/apass-tool-0.86.0-linux-x64.tar.gz"
  version "0.86.0"
  sha256 "3a5522ba28ee3fa2bc2098fa08153e065b342e8a79cb02ae23af5e01ccf5fe49"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.86.0/apass-tool-0.86.0-osx-arm64.tar.gz"
      sha256 "a28f19380e06ad231a3b6bbd7c7bd116b353d02fb0b4d8008005dc4730cedc28"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.86.0/apass-tool-0.86.0-osx-x64.tar.gz"
      sha256 "4a1dd2fbdaa362258853cd8c670523935c373b92b9ef4f774793d45db6c7b55e"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
