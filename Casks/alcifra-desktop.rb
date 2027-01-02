# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.89.1"
  sha256 arm:   "7aad4540f4d79e3e68a2bba9376f3e03c24f91a7fb773bccead9433d6d6c701c",
         intel: "721d88c6dd66a7eedadf13247cd7e76ac3a19639bf45fc6311daaa32af7bc897"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
