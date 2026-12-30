# AGENTS.md

Before changes, read the current
[Pyrlyn organization policy](https://github.com/pyrlyn/.github/blob/main/docs/Home.md),
including the Markdown filename rule. Apply only
[engineering profiles](https://github.com/pyrlyn/.github/blob/main/docs/profiles/index.md)
relevant to this repository.

Follow more-specific project and nested agent instructions without silently waiving
mandatory organization safety or owner-approval rules. If applicable instructions conflict
or the canonical policy is unavailable for a policy-sensitive change, ask the maintainer.

If an AGENTS.md or CLAUDE.md exists higher in the tree, follow it too; on conflict, ask the creator.

## What this tap is

Homebrew tap for listepo tools. Three definitions:

| File | Kind | What it installs |
| --- | --- | --- |
| `Casks/ketch.rb` | cask `ketch` | Staged bootstrap of ketch. `stage_only`: the cask does not link a binary into the prefix; postflight runs `ketch self install` or `self upgrade` into `~/.ketch`. |
| `Casks/mailune.rb` | cask `mailune` | Nothing yet: `disable!` is set until a public Mailune DMG exists. |
| `Formula/rtok.rb` | formula `rtok` | The `rtok` binary from a `pyrlyn/rtok` release tarball, into `bin`. |

The README documents `brew tap pyrlyn/tap`. This checkout's `origin` is
`git@github.com:listepo/homebrew-tap.git`. `plan.md` also names
`https://github.com/pyrlyn/homebrew-tap`.

All three files are maintained in this repo. `Casks/ketch.rb` is edited by hand: ketch no longer generates it. `Formula/rtok.rb` is updated with `scripts/sync-rtok.py`.

## Commands

```bash
brew tap pyrlyn/tap
brew install --cask ketch
brew install rtok
```

Checks:

```bash
brew ruby test/tap_definitions_test.rb   # every definition loads in Homebrew
python3 -m unittest discover -s test     # scripts/sync-rtok.py, offline
brew test rtok                           # after installing it: runs `rtok --version`
```

A cask has no `test do` block, and Homebrew cannot read a cask that contains one.

## Do not

Do not invent bottle or release URLs. Change a `url` or `sha256` only when the matching upstream release artifact is already published.

## Documentation

The repository root is the Obsidian vault (`.obsidian/`); notes live in `docs/` and start
from `docs/Home.md`. This vault uses internal wiki-links and embeds; use
Markdown links for external URLs and source files.
Follow the [organization Markdown vault rules](https://github.com/pyrlyn/.github/blob/main/docs/markdown-vault.md).

## CI workflows

The project-specific CUE definitions are in `ci/cue` and use [pyrlyn/ci](https://github.com/pyrlyn/ci).
Follow the [CUE-generated CI profile](https://github.com/pyrlyn/.github/blob/main/docs/profiles/ci-cue.md).
Use these actual generator commands:

```bash
bash ci/cue/gen.sh         # write the workflows
bash ci/cue/gen.sh check   # what CI checks
bash ci/cue/gen.sh update  # take the newest pyrlyn/ci, then write them
```
