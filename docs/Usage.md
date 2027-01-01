---
title: Usage
tags:
  - homebrew-tap
  - guide
---

# Usage

How to install from the tap and how to work on it. The repository has nothing to build.

## Tools

From [toolchain.md](../toolchain.md):

| Program | Why |
| --- | --- |
| [brew](https://brew.sh) | Installs and tests the tap. |
| git | Version control. |

`scripts/sync-rtok.py` and its tests also need `python3`, standard library only.

## Installing

```bash
brew tap pyrlyn/tap
brew install --cask ketch
brew install rtok
```

`ketch` is a cask for arm64 macOS; `rtok` is a formula for arm64 macOS and x86_64 Linux.
[[Packages]] says what each one puts on the machine. The `mailune` cask is disabled and cannot be
installed yet.

## Tests

The [`tests`](../.github/workflows/tests.yml) workflow runs the first and the last command on pushes
to `main` and once per pull request, when it is opened or marked ready for review; a `/ci` comment
runs them for the last commit. A Linux job tests the script, then a macOS job loads the definitions.
The `--downloads` check is run by hand: use it before a pull request that changes a `url` or `sha256`.

```bash
brew ruby test/tap_definitions_test.rb                  # every definition loads in Homebrew
brew ruby -- test/tap_definitions_test.rb --downloads   # also compare each download's sha256
python3 -m unittest discover -s test                    # scripts/sync-rtok.py, offline
```

The `rtok` formula has a `test do` block that runs the installed binary with `--version`:

```bash
brew test rtok
```

Casks have no test stanza and `brew test` takes formulae only, so there is no smoke test for
`ketch` or `mailune`.

## Maintaining the definitions

| File | How it changes |
| --- | --- |
| `Casks/ketch.rb` | Edited by hand in this repository when a ketch release is to be shipped. |
| `Casks/mailune.rb` | Edited by hand; stays disabled until a public DMG exists. |
| `Formula/rtok.rb` | `python3 scripts/sync-rtok.py --apply` writes the version and checksums of the latest stable rtok release. Without `--apply` it only verifies them. |

Change a `url` or `sha256` only when the matching upstream release artifact is already
published; this rule is in [AGENTS.md](../AGENTS.md).

## Other files at the root

| File | Role |
| --- | --- |
| `.coderabbit.yaml` | The organization's CodeRabbit review configuration, synced into this repository. |
| `renovate.json` | Extends the organization's shared Renovate preset. |
| `.github/FUNDING.yml` | Funding links. |
| `sonar-project.properties` | Settings of the SonarCloud scan. |
