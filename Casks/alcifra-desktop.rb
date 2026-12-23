# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.81.0"
  sha256 arm:   "5c34edc922006b3f7bcbd8af0a67616d9a1862f269ee2047ff913275343e50dd",
         intel: "e54222e8f0f1159497cc422b11f8df67643029d261c6378222687a83248883e5"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
