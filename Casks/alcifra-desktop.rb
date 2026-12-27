# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.86.0"
  sha256 arm:   "4d1e1b26c8ff7a962e2a3b5ea3f76b4f4277e46c0390e986489e8a062a6946f9",
         intel: "3c803f52c51990eb713b27f6102c62fb1f3af4c004b6c59cb00bd63e524e3173"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
