<h1><picture><source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.svg"><img src="assets/logo.svg" width="32" height="32" align="absmiddle" alt=""></picture> pyrlyn/homebrew-tap</h1>

Homebrew tap for pyrlyn tools.

This tap currently ships `Casks/ketch.rb`, `Casks/mailune.rb` (arm64 only) and `Formula/rtok.rb`.

```bash
brew tap pyrlyn/tap
brew install --cask ketch     # Apple Silicon macOS
brew install pyrlyn/tap/rtok  # Apple Silicon macOS or Linux x64
```

`Casks/ketch.rb` is maintained by hand: ketch's releases do not update it. `Casks/mailune.rb` is
disabled until Mailune has a public release, so it cannot be installed yet.
RTOK uses the latest stable [GitHub Release](https://github.com/pyrlyn/rtok/releases/latest).
A packaging update goes through a pull request in this tap. Run `python3 scripts/sync-rtok.py`
to verify both published archives' digest metadata against `SHA256SUMS`, or add `--apply`
to update the formula. The updater does not publish a release or push changes.
Check the formula with `brew test pyrlyn/tap/rtok` after installing it.

## SonarCloud

CI-based static analysis runs with the organization-provided `SONAR_TOKEN` on
main pushes and same-repository non-Dependabot pull requests. Automatic Analysis
must be disabled before enabling this workflow. Fork PRs are not given the token.
No coverage report is imported; existing test gates remain independent.

A pull request is scanned once, when it is opened or marked ready for review, and never as a
draft. Comment `/ci` on it to scan its last commit.
