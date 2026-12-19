# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.78.0"
  sha256 arm:   "9979515292a84a5306407bb0e60c8fa3bcbf40972b9160cb26faa528d44d63a9",
         intel: "0b3b695e25b16b7c063693729f0cfcfb7941a0cb987ffe6b6a40dc80b6e2d2fd"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
