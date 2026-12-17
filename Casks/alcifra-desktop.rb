# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.76.0"
  sha256 arm:   "94a44e2572abe2c51d25364e2a9e26a07a8077f444e50ed2880d033e57b437ab",
         intel: "37b3b5c69f9895ed981e18aab95e29970ee248a4f5b6a8eed8322b4ca6765417"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
