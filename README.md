# Prova Homebrew Tap

[Prova](https://github.com/prova-rs/prova) is a programmable, language-agnostic black box
acceptance-test runner.

## Installation

```shell
brew tap prova-rs/tap
brew install prova
```

Run `brew tap` first, as above. Current Homebrew loads formulae only from trusted taps, and an
explicit `brew tap` is what trusts this one. If you installed by full name
(`brew install prova-rs/tap/prova`) and Homebrew reports the tap as untrusted, trust it and retry:

```shell
brew trust --tap prova-rs/tap
```

### No Xcode needed

Every formula ships a bottle for macOS on Apple silicon (macOS 11 or later) and for Linux on x86_64
and arm64, so `brew install` pours the prebuilt binary and never asks for Xcode or the Command Line
Tools. Before bottles, Homebrew treated the install as a source build and refused it when the
Command Line Tools were out of date ([#3](https://github.com/prova-rs/homebrew-tap/issues/3)).

On an Intel Mac there is no build to install; use Linux or an Apple silicon Mac.

To pin a major line or an exact version:

```shell
brew install prova@0        # latest stable 0.x
brew install prova@0.1.0    # exactly 0.1.0
```

## How formulas get here

Nothing in `Formula/` is hand-edited. Releasing `prova-rs/prova` sends a `repository_dispatch`
(`update-formula`) carrying the version and each platform archive's URL + SHA256; the
[Update Formula](.github/workflows/update_formula.yaml) workflow renders the formulas from the
Archetect archetype in [`archetype/`](archetype), bottles each one on macOS and both Linux
architectures, publishes the bottles as a release of this tap (`prova-X.Y.Z`), proves on every
platform that a plain `brew install` pours a bottle and runs the right version, and only then
commits the formulas.

Each release writes up to three formulas:

| Formula | When | Tracks |
| --- | --- | --- |
| `prova@X.Y.Z` | every release, prereleases included | that exact version |
| `prova@X` | stable releases only | latest stable of major line X |
| `prova` | latest stable of the newest major line | the current release |

Prereleases never move `prova` or `prova@X`. Only the 5 most recent pinned formulas per major
line are retained; the `prova@X` aliases are never pruned.
