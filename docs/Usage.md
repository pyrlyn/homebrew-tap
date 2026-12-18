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

## Installing

```bash
brew tap pyrlyn/tap
brew install --cask ketch
brew install --cask mailune
brew install rtok
```

`ketch` and `mailune` are casks for arm64 macOS. `rtok` is a formula. [[Packages]] says what each
one puts on the machine.

## Smoke tests

The `rtok` formula has a `test do` block that runs the installed binary with `--version`:

```bash
brew test rtok
```

Casks have no test stanza and `brew test` takes formulae only, so there is no smoke test for
`ketch` or `mailune`. [AGENTS.md](../AGENTS.md) still lists `brew test --cask ketch`; that command
does not exist.

## Maintaining the definitions

| File | How it changes |
| --- | --- |
| `Casks/ketch.rb` | Overwritten by `scripts/cask.sh` in the ketch repository on each ketch release. Do not edit it here. |
| `Casks/mailune.rb` | Edited in this repository. |
| `Formula/rtok.rb` | Edited in this repository. |

Change a `url` or `sha256` only when the matching upstream release artifact is already
published; this rule is in [AGENTS.md](../AGENTS.md).

> [!warning]
> The README says `Formula/rtok.rb` is updated by a `sync-rtok.yml` workflow. That workflow is
> not in the repository; [plan.md](../plan.md) task T1 tracks the correction.

## Other files at the root

| File | Role |
| --- | --- |
| `.coderabbit.yaml` | The organization's CodeRabbit review configuration, synced into this repository. |
| `renovate.json` | Extends the organization's shared Renovate preset. |
| `.github/FUNDING.yml` | Funding links. |
