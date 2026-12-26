# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.85.0"
  sha256 arm:   "a4b47997f857e2dbc875e9a07f49dbda9ec6102c84b62a4d7a8ee3e168cf34e7",
         intel: "b913e037b1e6d31461d3394d585e08cf2325bc9dc4883d469f7d635e60d98c83"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
