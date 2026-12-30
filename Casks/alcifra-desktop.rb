# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.87.4"
  sha256 arm:   "4f8de957ed43556753794e1eefdf3ad756e9b2191874e2238f674ddf3806c024",
         intel: "6965fe4a7a9b85dabfdbf6d4ee84cdea0402f77debbe71f14b95eba1749e09f9"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
