# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.89.0"
  sha256 arm:   "2b5c23804a5a962212d1eee0d9f62e28fd0b85e74b76dd3ed551504066dedd35",
         intel: "8d6807122edc2422658cc4b0ce993bf516995371a3eaaea584e67146c40a82d3"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
