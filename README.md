# pyrlyn/homebrew-tap

Homebrew tap for pyrlyn tools.

This tap currently ships `Casks/ketch.rb`, `Casks/mailune.rb` (arm64 only) and `Formula/rtok.rb`.

```bash
brew tap pyrlyn/tap
brew install --cask ketch
brew install --cask mailune  # disabled until a public release exists
brew install rtok
```

## How the files are maintained

All three files are edited by hand in this repository. No release workflow in `pyrlyn/ketch`,
`pyrlyn/rtok` or `pyrlyn/mailune` writes here, and this repository has no sync workflow
(`scripts/cask.sh`, which once generated `Casks/ketch.rb` in `pyrlyn/ketch`, no longer exists).

Change a `url` or `sha256` only when the matching release asset is published, and take the
checksum from that asset.

## Status

Only prereleases are published, so the tap pins them: `rtok` 0.19.0-pre.1 (macOS arm64,
Linux x86_64) and `ketch` 0.0.4 (macOS arm64). The `mailune` cask is disabled: `pyrlyn/mailune`
is private, so its release assets cannot be downloaded without a GitHub login.
