# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.80.1"
  sha256 arm:   "bfde069c93793c6456948cecf1fdebb0d39bb90a2ce5a872e96c28ae2a180b25",
         intel: "67ce220afda7a294e8a80358ea493affd82b3bdc80d2ef8086f6fc98745efe9b"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
