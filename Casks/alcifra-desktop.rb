# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.82.0"
  sha256 arm:   "6b3de90407ad40db66f5fb31d844fa3ff60ed5b994fab66b3d0abf5c4fa75185",
         intel: "c7f454357d78a940ce6ea9457752f09358a21e5c2159af406fb4b9e13e981a2b"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
