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

### "Your Xcode is too outdated"

The formulae install a prebuilt binary but don't publish bottles yet, so Homebrew treats the install
as a source build and requires the newest Xcode and Command Line Tools first
([#3](https://github.com/prova-rs/homebrew-tap/issues/3)). Either update both, or install the
release archive directly after checking its checksum:

```shell
V=v0.30.14; A=prova-$V-macos-arm64.tar.gz      # or linux-x86_64 / linux-arm64
curl -fLO https://github.com/prova-rs/prova/releases/download/$V/$A
curl -fLO https://github.com/prova-rs/prova/releases/download/$V/$A.sha256
shasum -a 256 -c $A.sha256                     # Linux: sha256sum -c
tar xzf $A && install prova-$V-macos-arm64/prova ~/.local/bin/
```

To pin a major line or an exact version:

```shell
brew install prova@0        # latest stable 0.x
brew install prova@0.1.0    # exactly 0.1.0
```

## How formulas get here

Nothing in `Formula/` is hand-edited. Releasing `prova-rs/prova` sends a `repository_dispatch`
(`update-formula`) carrying the version and each platform archive's URL + SHA256; the
[Update Formula](.github/workflows/update_formula.yaml) workflow renders the formulas from the
Archetect archetype in [`archetype/`](archetype) and commits them.

Each release writes up to three formulas:

| Formula | When | Tracks |
| --- | --- | --- |
| `prova@X.Y.Z` | every release, prereleases included | that exact version |
| `prova@X` | stable releases only | latest stable of major line X |
| `prova` | latest stable of the newest major line | the current release |

Prereleases never move `prova` or `prova@X`. Only the 5 most recent pinned formulas per major
line are retained; the `prova@X` aliases are never pruned.
