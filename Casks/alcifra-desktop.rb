# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.84.0"
  sha256 arm:   "2176e6c7bffdaaa4f997e2f169126ccbca334265dc8dbdf5d6943ba706ddeeb5",
         intel: "154319ce3a3dfb8ce9a9f21a5b2230c9bf388c35394c28374f402792a80c1169"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
