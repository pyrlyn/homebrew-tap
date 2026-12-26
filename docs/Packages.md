---
title: Packages
tags:
  - homebrew-tap
  - reference
---

# Packages

What the tap installs. Each section is read from the definition file it names. See [[Usage]] for
the install commands.

## ketch (cask)

File: [Casks/ketch.rb](../Casks/ketch.rb)

> [!note]
> The file is maintained by hand in this repository; ketch no longer generates it. Only
> prereleases of the Kotlin port are published, so the cask pins one of them. After a new release,
> set `version` and take `sha256` from the release asset's digest.

- Downloads `ketch-v<version>-aarch64-apple-darwin.tar.gz` from the `pyrlyn/ketch` release of the
  cask's version. Requires arm64 (`depends_on arch: :arm64`).
- `stage_only true`: Homebrew links nothing into its prefix. The cask only delivers a bootstrap
  binary.
- After install, the cask removes the quarantine attribute from the staged files, then runs the
  staged binary once: `ketch self upgrade` when `~/.ketch/store/ketch` exists, otherwise
  `ketch self install`. ketch installs itself into `~/.ketch`.
- On uninstall it runs `ketch self uninstall -y --keep-packages --no-brew`, which removes the
  ketch package and leaves the packages ketch installed.
- `zap` moves `~/.ketch` to the trash.
- The caveat tells the user to add `~/.ketch/bin` to `PATH`.
- `livecheck` follows the latest GitHub release.
- It has no `test do` block: a cask has no test stanza, and Homebrew cannot read a cask that
  contains one.

```mermaid
flowchart LR
    A[brew install --cask ketch] --> B[stage tarball]
    B --> C{~/.ketch/store/ketch exists?}
    C -- yes --> D[ketch self upgrade]
    C -- no --> E[ketch self install]
    D --> F[ketch lives in ~/.ketch]
    E --> F
```

## mailune (cask)

File: [Casks/mailune.rb](../Casks/mailune.rb)

> [!warning]
> The cask is disabled with `disable!`, so Homebrew refuses to install it: `pyrlyn/mailune` is a
> private repository and has no release that can be downloaded. The version, URL and `sha256` in
> the file are placeholders. Replace them and remove `disable!` once a public DMG exists.

- Names `Mailune-<version>-aarch64.dmg` on the `pyrlyn/mailune` release and would install
  `Mailune.app`. Requires arm64; there is no Intel cask.
- `zap` moves `~/Library/Application Support/app.mailune.macos` to the trash.
- `livecheck` follows the latest GitHub release.
- It has no `test do` block.

## rtok (formula)

File: [Formula/rtok.rb](../Formula/rtok.rb)

- Pins a stable `pyrlyn/rtok` release. Downloads
  `rtok-v<version>-macosArm64.tar.gz` on arm64 macOS and `rtok-v<version>-linuxX64.tar.gz` on
  x86_64 Linux; `depends_on arch:` refuses other machines.
- Installs the `rtok` binary into `bin` and the tarball's `plugins` and `skills` folders into
  `pkgshare`.
- The `test do` block checks that `rtok --version` prints `rtok <version>` and that both folders
  are in `pkgshare`.
- `scripts/sync-rtok.py` checks the latest stable release's digests against its `SHA256SUMS`;
  `--apply` writes the new version and checksums into the formula.
