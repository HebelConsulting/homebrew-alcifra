# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.72.0"
  sha256 arm:   "064d444502134fd61841354899d0897101315d3524790e3a98ba6e4a8f661667",
         intel: "6568c2eef9328380fbbb5c2f70e06899dd49e85df6be59b60e05f04622142fa4"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
