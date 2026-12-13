# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.71.0"
  sha256 arm:   "c0abfab5d2dfeed0e8932e09a5dd13135a02ddf3bdfb65348df56634574be19a",
         intel: "6034f474631d60312b7a0b6ded6f1d03f1dff85fff8f70c00a1d088c2b2fc050"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
