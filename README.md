# homebrew-alcifra

The Homebrew tap for **Alcifra**:

```sh
brew tap HebelConsulting/alcifra
brew trust HebelConsulting/alcifra  # once per tap: current Homebrew refuses a third-party tap until trusted
brew install alcifra-cli apass      # the console tools (the `alcifra` command comes from `alcifra-cli`)
brew install --cask alcifra-desktop # the desktop client (macOS)
```

`brew trust` asks Homebrew to accept formulae and casks from this tap; without it, `brew install` refuses with
"untrusted tap" and names this very command. Everything installed is still verified against the release archives'
checksums, and the desktop `.dmg` is signed and notarized.

- `Formula/alcifra.rb` — the administrative CLI, a self-contained single-file binary (no .NET needed).
- `Formula/apass.rb` — the password-store CLI.
- `Casks/alcifra-desktop.rb` — the desktop client, from the notarized `.dmg`s.

The formulae and the cask are **generated** — do not edit them here. They are rendered by
`HebelConsulting/alcifra-linux-packages` (`scripts/publish.sh`, templates in `packaging/tap/`) on every release.
Linux users who prefer their distribution's package manager get signed rpm/apt repositories from the same
publisher: <https://hebelconsulting.github.io/alcifra-linux-packages/>.

Design: ADR 1166 in the AlcifraPrivate repository.
