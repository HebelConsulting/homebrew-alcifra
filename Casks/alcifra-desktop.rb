# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.87.5"
  sha256 arm:   "183006bb54c370c75d0676a2fb775489f97faa3b73257a9b9ed912e155806cb9",
         intel: "b167c7ff373b53e19b0ce9253ddba20eaf59c6d490f24410d39efc84b030ef8f"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
