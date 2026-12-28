# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.87.0"
  sha256 arm:   "3e9e48c75a8300606813a2a10240a6e3b3e6c7d3d56d9fa99312ff1fc628374d",
         intel: "954a16066d74d07b7364b53537c065f7ed076261e4f93536337e0e457ff5b48c"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
