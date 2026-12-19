# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.77.0"
  sha256 arm:   "2f2bfaf5e29a7da1eceba7562a19926c85d787ffc49885029c979536ef23d6de",
         intel: "85cb482453a15d8525919d72f29d9310b6e76e629a6cca6cbf9af0ad46d30d7e"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
