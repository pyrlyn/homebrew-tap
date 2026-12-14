# pyrlyn/homebrew-tap

Homebrew tap for pyrlyn tools.

This tap currently ships `Casks/ketch.rb`, `Casks/mailune.rb` (arm64 only) and `Formula/rtok.rb`.

```bash
brew tap pyrlyn/tap
brew install --cask ketch
brew install --cask mailune  # arm64 macOS app; no Intel cask
brew install rtok
```

## How the files are maintained

All three files are edited by hand in this repository. No release workflow in `pyrlyn/ketch`,
`pyrlyn/rtok` or `pyrlyn/mailune` writes here, and this repository has no sync workflow. The
`Casks/ketch.rb` header still names `scripts/cask.sh` in `pyrlyn/ketch`, which no longer exists.

Change a `url` or `sha256` only when the matching release asset is published, and take the
checksum from that asset.

## Status

The pinned versions (`ketch` 0.10.0, `mailune` 0.1.0, `rtok` 0.1.0) name GitHub releases that
are no longer published, so installing from this tap fails until each file is moved to a current
release.
