# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.75.0"
  sha256 arm:   "2cd6a74025b6530abdc79f29855a7b919d87ba42e7727de59917ad67a8ae60f2",
         intel: "a1167190cbc6aebae1a188d7fde1aea7d8b4cf48d7e4b2724e1d4dcddc394c8d"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
