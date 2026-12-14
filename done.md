# Done

### T1. Fix stale README: the sync workflow it describes was removed

`README.md` says `Formula/rtok.rb` is updated by `.github/workflows/sync-rtok.yml`, but that workflow was deleted in commit `dc0bd49` ("Remove unused sync-rtok GitHub Actions workflow") and no `.github` directory exists. The formula is maintained by hand and stays pinned at 0.1.0. Done means: either the automation is restored (sync workflow, or a release hook in rtok) or the README is rewritten to describe the real manual process. While there, confirm which remote is canonical: `origin` points at `listepo/homebrew-tap`, while the README and formula URLs point at the `pyrlyn` org.

The README now says all three files are edited by hand: no release workflow in `pyrlyn/ketch`,
`pyrlyn/rtok` or `pyrlyn/mailune` writes to the tap (their `release.yml`
files name no tap or cask), and `scripts/cask.sh` is gone from `pyrlyn/ketch`. The canonical
remote is `pyrlyn/homebrew-tap`: `listepo/homebrew-tap` redirects to it. The README also states
that the pinned ketch 0.10.0, mailune 0.1.0 and rtok 0.1.0 releases are no longer published
(every URL returns 404), so installs fail until the files move to current releases; that move is
an owner decision and is not part of this task.

### T3. Add the required project files

The project was missing `AGENTS.md`, `done.md`, `roadmap.md`, `ideas.md`, and `toolchain.md`. Done means: all files exist, with the tap's actual toolchain (brew, git) listed in `toolchain.md`.

Those files are in the repo root. `toolchain.md` lists brew and git. The formula and cask smoke tests stay on T4 until `brew test` is run.

### T2. Drop Intel macOS variants or confirm they are still published

Workspace policy removed `x86_64-apple-darwin` from all projects, but `Casks/ketch.rb` still declares an `intel: "x86_64"` sha256 and `Formula/rtok.rb` still has an Intel macOS block. If the ketch and rtok release pipelines no longer publish `x86_64-apple-darwin` artifacts, those URLs 404 for Intel Mac users. Done means: either the Intel blocks are removed from the cask template (`scripts/cask.sh` in ketch) and the rtok formula generator, or it is documented that Intel artifacts are still published deliberately.

The Intel blocks are gone: commit `5e1e869` (#3) removed the Intel macOS url and install branch from `Formula/rtok.rb` (the Linux x86_64 branch stays) and left `Casks/ketch.rb` with the arm64 tarball and `depends_on arch: :arm64`. ketch's `scripts/cask.sh` emits no Intel variant, as the 0.10.0 cask from #4 shows, and rtok's `dist-workspace.toml` builds no `x86_64-apple-darwin` artifact.
