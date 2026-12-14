# homebrew-tap

<https://github.com/pyrlyn/homebrew-tap>

Homebrew tap distributing pyrlyn tools: the `ketch` and `mailune` casks and the `rtok` formula, all maintained by hand.

| # | Status | Priority | Complexity | Readiness | Agent |
| --- | --- | --- | --- | --- | --- |
| T4 | in progress | P2 | 2 | 70% | Cursor / grok 4.7 |

### T4. Add rulebook files and formula smoke tests

The tap had `README.md`, `plan.md`, and `todo.md`, and no `AGENTS.md`, `done.md`, `roadmap.md`, `ideas.md`, or `toolchain.md`. `Formula/rtok.rb` and `Casks/ketch.rb` had no `test do` block.

Read the README, the cask, and the formula. Write the five docs from those files. Add a `test do` that runs `--version` on `bin/rtok`, and one that runs `--version` on the staged `ketch` binary (`stage_only` does not link it into the prefix). Do not change download URLs. Leave `brew test` unrun. The cask header says the next ketch release overwrites `Casks/ketch.rb`; the generator lives outside this repo.
