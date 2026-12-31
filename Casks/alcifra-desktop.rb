# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.88.0"
  sha256 arm:   "4debd6b78a3f7c3029fe0df1355ef8eb5a4320549d602af75f6db1ece869dff9",
         intel: "bf1b09565c0aed7f23d8ae59f6795635d49f14e3b032649ec6f76211caf03d77"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
