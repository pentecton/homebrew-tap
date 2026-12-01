# Pentecton Homebrew tap

This repository holds the Homebrew casks and formulae of Pentecton projects.

## Packages

| Package | Type | What it is | Needs |
| --- | --- | --- | --- |
| [radiotype](https://github.com/pentecton/radiotype) | cask | Offline push-to-talk dictation for macOS | Apple Silicon, macOS 15 or later |

## Install

Use the full name of the package, `pentecton/tap/<package>`:

```sh
brew install --cask pentecton/tap/radiotype
```

For a formula, leave out `--cask`. The full name tells Homebrew that you trust
this package from this tap. Homebrew does not load a package from a tap that is
not trusted.

## Update

```sh
brew upgrade --cask radiotype
```

## Remove

```sh
brew uninstall --cask radiotype
```

For a cask, add `--zap` to also remove the settings and the data of the app.

## How the packages are made

Each release of a project makes its own cask or formula and publishes it with
the release. That file is then copied into this repository (`Casks/` or
`Formula/`) with no change.

Each package pins the version and the SHA-256 of the release download. Homebrew
checks the download against that SHA-256 before it installs. A package from
this tap does not run a script at install. An app in a cask is signed with a
Developer ID and notarized by Apple.

To check a release yourself, see the README of the project.

## Report a problem

Report a problem with a package in the repository of that project. The table
above links to each one.
