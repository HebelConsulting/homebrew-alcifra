# Rendered by scripts/publish.sh from packaging/tap/alcifra-desktop.rb.tpl — edit the template, never this file.
cask "alcifra-desktop" do
  arch arm: "arm64", intel: "x64"

  version "0.87.3"
  sha256 arm:   "c5f5a8f6e3f08f3849f82eae7f8fb36c54ba606edac291dd89faf199455d52c3",
         intel: "4408d3bca406efede9bc63663e139558931d74c05ee66a4129a5b3833c341e79"

  url "https://github.com/HebelConsulting/Alcifra/releases/download/v#{version}/Alcifra-#{version}-#{arch}.dmg"
  name "Alcifra"
  desc "Desktop client for an Alcifra installation"
  homepage "https://alcifra.dev/"

  app "Alcifra.app"
end
