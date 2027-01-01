---
title: Remaining work
tags:
  - homebrew-tap
  - reference
---

# Remaining work

As of 2026-12-31, the `rtok` formula (0.21.0) and the `ketch` cask (0.0.4) are current, and the `mailune` cask is
disabled until its app has a public release. [[Overview]] describes the tap, [[Packages]] each definition.

## P2: planned

- [ ] **Run the tests in CI.** A definition that Homebrew rejects must not reach `main`, because a merge is what
  `brew update` gives to users. Done when pull requests run `python3 -m unittest discover -s test` on Linux and
  `brew ruby test/tap_definitions_test.rb` on macOS.
  Source: [[2026-12-27-review-notes#Checks that nothing runs|review notes]], [[Usage]].

## P3: polish

- [ ] **Clear errors in the rtok sync script.** Done when a release without an expected file or digest gives the
  script's own message instead of a traceback.
  Source: [scripts/sync-rtok.py](../scripts/sync-rtok.py), [[2026-12-27-review-notes|review notes]].
- [ ] **Refresh the plan files.** T1 is done and T4 nearly so, but both are still listed as open. Done when they are in
  [done.md](../done.md) and the plan files describe today's tap.
  Source: [plan.md](../plan.md), [todo.md](../todo.md), [roadmap.md](../roadmap.md).
- [ ] **Enable the `mailune` cask.** Done when the app has a public DMG and the cask has its URL and checksum.
  Source: [Casks/mailune.rb](../Casks/mailune.rb).

## In progress

No pull request is open.
