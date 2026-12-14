# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.73.0"
  sha256 arm:   "da4dcd1a3b2c328e989a356bc7b68de801ea40e339dfc2aad1f34dd2261d1fcf",
         intel: "efa0c69a8b88c7c9679eb823ebfef1450c014965c6e33545968432d552097d6a"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
