# Rendered by scripts/publish.sh from packaging/tap/apass.rb.tpl — edit the template, never this file.
class Apass < Formula
  desc "Password-store CLI for an Alcifra installation"
  homepage "https://alcifra.dev"
  # The package-manager-neutral default (everything that is not macOS runs this archive); the on_macos blocks
  # below override it there. Homebrew's formula audit allows no url inside on_linux, and a top-level url AFTER
  # on_macos would override it again on a Mac — the order is load-bearing, not style.
  url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.74.0/apass-tool-0.74.0-linux-x64.tar.gz"
  version "0.74.0"
  sha256 "ed177612273a9a4f339a070f6e22c0446426421b05da931f67b82457087fd7f3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.74.0/apass-tool-0.74.0-osx-arm64.tar.gz"
      sha256 "f4e0b49818480ae1cab09511c1dd3bd1bdcd8d6d6982d1e52a1ab8b0225577eb"
    else
      url "https://github.com/HebelConsulting/Alcifra/releases/download/v0.74.0/apass-tool-0.74.0-osx-x64.tar.gz"
      sha256 "648d8a6466c321a7659b6d016f779fbb87622086056c87e3b7e178ca3c0aa59f"
    end
  end

  def install
    bin.install "apass"
  end

  test do
    system "#{bin}/apass", "--help"
  end
end
