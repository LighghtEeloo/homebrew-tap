# homebrew-tap

Personal Homebrew tap for [LighghtEeloo](https://github.com/LighghtEeloo)'s macOS apps and CLI tools.

## Packages

| Package | Type | Description |
| --- | --- | --- |
| [Picnic](https://github.com/LighghtEeloo/picnic) | Cask | Companion reader for printed Japanese manga (macOS 14+, Universal) |

## Install

```sh
brew install --cask lighghteeloo/tap/picnic
```

Or tap first:

```sh
brew tap lighghteeloo/tap
brew install --cask picnic
```

## Upgrade

```sh
brew update
brew upgrade --cask lighghteeloo/tap/picnic
```

## Uninstall

```sh
brew uninstall --cask lighghteeloo/tap/picnic
```

Pass `--zap` only if you also want to remove Picnic's saved pages, preferences, and optional VOICEVOX cache.
