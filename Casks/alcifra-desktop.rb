# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.87.2"
  sha256 arm:   "d365a76102776279db06ca8b402a3ec301a5bc65083dfdc9da0e70da0592406e",
         intel: "1e17262fea5246233e68902958418aa7bb5fd85bcb9b07419348caa74d230489"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
