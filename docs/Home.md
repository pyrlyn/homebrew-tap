---
title: homebrew-tap documentation
tags:
  - homebrew-tap
  - moc
---

# homebrew-tap documentation

Map of the notes in this vault. The repository root is the vault; notes live in `docs/`.

> [!note]
> Homebrew reads formulae from `Formula/` and casks from `Casks/`, and only Ruby files there.
> `docs/` and `.obsidian/` hold no Ruby files and are not part of what the tap installs.

## Understand

- [[Overview]]: what the tap is, how it is laid out and what state it is in.
- [[Packages]]: the two casks and the formula, and what each one does.

## Work with it

- [[Usage]]: installing from the tap, the tests and how the definitions are maintained.
- [[2026-12-27-review-notes|Review notes (Dec 27)]]: remarks from the third code review.
- [[remaining-work|Remaining work]]: what is left to do, in priority order.

## Root files

- [README](../README.md): the tap in short and the install commands.
- [AGENTS.md](../AGENTS.md): rules for working in this repository.
- [plan.md](../plan.md), [todo.md](../todo.md), [done.md](../done.md): open and finished tasks.
- [roadmap.md](../roadmap.md) and [ideas.md](../ideas.md): approved and unapproved future work.
- [toolchain.md](../toolchain.md): the programs this repository needs.
