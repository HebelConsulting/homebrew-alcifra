# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.74.0"
  sha256 arm:   "429a8589bd926482e98dae0d0b7ffb833cf2476261d78a015b5ec89e03a0024c",
         intel: "31eb511578c2a1dc617fa21bafc326d97354e433c642657a8b7cfd79040581bb"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
