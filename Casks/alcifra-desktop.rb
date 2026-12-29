# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.87.1"
  sha256 arm:   "0a334b8721284bb6554eca63693296a546938d9c75378d3187afd07d4400690d",
         intel: "6cbc90b27bdc08fd2ce6989ece2b4f1edcf6d377c509cbcb305ce41d183c7604"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
