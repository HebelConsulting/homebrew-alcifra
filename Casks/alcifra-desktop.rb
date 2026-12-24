# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.83.0"
  sha256 arm:   "8be125bf543f8d5b906bce2d2e85637eca6c7adc4312ab243377029cbf09e58a",
         intel: "a18fac5b73d67f1ebc5f3f1fd55f09298bff48066889116fbcb4091c8aa5074f"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
