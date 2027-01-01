---
title: Review notes (Dec 27)
tags:
  - homebrew-tap
  - reference
---

# Review notes (Dec 27)

Third review pass over `main` at `e33c2b8`: `Casks/ketch.rb`, `Casks/mailune.rb`, `Formula/rtok.rb`,
`scripts/sync-rtok.py` and both test files. No bugs found. `python3 -m unittest discover -s test`
passes; the Homebrew checks could not run here (no `brew`).

## Checks that nothing runs

- CI runs only the CUE drift check and SonarCloud. Neither `brew ruby test/tap_definitions_test.rb`
  (does every definition load in Homebrew) nor `python3 -m unittest discover -s test` runs on a pull
  request, so a cask or formula that Homebrew rejects can be merged, and a merge to `main` is what
  `brew update` hands to users. Suggest a macOS job for the first and a Linux job for the second in the
  shared CI config (the workflows are generated, so not changed here). Settled: `tests.yml` has both
  jobs, see [[Usage#Tests]].

## `scripts/sync-rtok.py`

- `release_info` indexes `assets[name]` and `asset["digest"]` directly. A release without one of the
  expected archives, or an asset without a `digest` field, ends in a `KeyError` traceback instead of
  the script's own "Invalid release asset metadata" message. The refusal is right; the message is not.
  Use `assets.get(name)` and `asset.get("digest")` and raise `ValueError` with the asset name.
