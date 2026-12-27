# AGENTS.md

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

Docs and specs are kept in Obsidian format. The repository root is the vault (`.obsidian/`);
notes live in `docs/` and start from `docs/Home.md`.

- Every note starts with YAML frontmatter: `title` and `tags` (the repository name plus the note
  type: `moc`, `overview`, `architecture`, `module`, `guide`, `reference`, `spec`, `research` or
  `adr`).
- Link notes with wiki-links (`[[Note]]`, `[[Note#Heading]]`, `[[Note|text]]`) and embed with
  `![[file]]`. Use Markdown links only for URLs and for source files and folders.
- Every new note is linked from `docs/Home.md` or from a note it links to. No orphan notes and no
  broken wiki-links.
- `README.md`, `AGENTS.md`, `CONTRIBUTING.md`, the changelog and the plan files stay plain GitHub
  Markdown.
- A change that alters behavior a note describes updates that note in the same pull request.

## CI workflows

`.github/workflows/*.yml` are generated from the CUE package in `ci/cue`, which takes the shared
rules from [pyrlyn/ci](https://github.com/pyrlyn/ci). Edit the CUE, never the YAML:

```bash
bash ci/cue/gen.sh         # write the workflows
bash ci/cue/gen.sh check   # what CI checks
bash ci/cue/gen.sh update  # take the newest pyrlyn/ci, then write them
```
