# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.79.0"
  sha256 arm:   "ee7abb7b55bc4b73065e8cd94de0d90e00fa2be0a9df9972bdb0156e590d83fd",
         intel: "5ca259a9811fd4ed127db341ec84c1b553835b1875def29cd7ea3b28d5ff6ac3"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
