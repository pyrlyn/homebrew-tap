---
title: Overview
tags:
  - homebrew-tap
  - overview
---

# Overview

`pyrlyn/homebrew-tap` is the Homebrew tap for pyrlyn tools. A user adds it with
`brew tap pyrlyn/tap` and installs from it with `brew install`. The repository holds package
definitions and one update script: there is nothing to compile.

## Layout

| Path | Role |
| --- | --- |
| [Casks/](../Casks) | Cask definitions: `ketch.rb` and `mailune.rb`. |
| [Formula/](../Formula) | Formula definitions: `rtok.rb`. |
| [scripts/](../scripts) | `sync-rtok.py`, which updates the rtok formula. |
| [test/](../test) | Checks for the definitions and for the script. |
| `docs/`, `.obsidian/` | This documentation. Not read by Homebrew. |
| Root Markdown files | README, working rules and the plan files. |

## Current state

| Definition | Kind | State |
| --- | --- | --- |
| `ketch` | cask | Installable. Maintained by hand; pins one release of ketch. |
| `mailune` | cask | Disabled: there is no public Mailune release. Its URL and checksum are placeholders. |
| `rtok` | formula | Installable. Follows the latest stable rtok release through `scripts/sync-rtok.py`. |

- All three definitions cover macOS on arm64 only. `rtok` also covers Linux on x86_64. There is
  no Intel macOS variant; [done.md](../done.md) task T2 records its removal.
- CI runs on pushes to `main` and once per pull request, when it is opened or marked ready for
  review. A `/ci` comment on the pull request runs it for the last commit.
  [tests.yml](../.github/workflows/tests.yml) has two jobs: the tests of `scripts/sync-rtok.py` on
  Linux, then `brew ruby test/tap_definitions_test.rb` on macOS, which fails when Homebrew rejects a
  cask or formula; see [[Usage#Tests]]. [sonarcloud.yml](../.github/workflows/sonarcloud.yml) checks
  the generated workflows and runs a SonarCloud scan.
- The `test do` block in `Formula/rtok.rb` needs an installed formula and is run by hand. The
  casks have no test block.

[[Packages]] describes each definition in detail.

## Related projects

| Project | Relation |
| --- | --- |
| [ketch](https://github.com/pyrlyn/ketch) | The cask installs the archive of one of its releases. |
| [rtok](https://github.com/pyrlyn/rtok) | The formula installs its release tarball. |
| [mailune](https://github.com/pyrlyn/mailune) | The disabled cask is prepared for the DMG of its desktop release. |
