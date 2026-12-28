# homebrew-tap

Personal Homebrew tap for [LighghtEeloo](https://github.com/LighghtEeloo)'s projects and selected third-party tools.

## Packages

### Projects

| Package | Type | Description |
| --- | --- | --- |
| [Per Window IME](https://github.com/LighghtEeloo/per-window-ime) | Cask | Remember the keyboard input source for each window (macOS 13+, Universal) |
| [Signal Tray](https://github.com/LighghtEeloo/signal-tray) | Cask | Unofficial menu bar companion for Signal Desktop (macOS 13+, Universal) |
| [Picnic](https://github.com/LighghtEeloo/picnic) | Cask | Companion reader for printed Japanese manga (macOS 14+, Universal) |
| [charcoal-dict](https://github.com/LighghtEeloo/charcoal) | Formula | Command-line dictionary using the Youdao dict API |
| [blooming-blockery](https://github.com/photonfoxlime/bb) | Formula | Structured document editor for designers and developers |
| [bibilili-cache](https://github.com/LighghtEeloo/bibilili) | Formula | Local cache companion service for the Bibilili browser extension |

### Selected Third-Party

| Package | Type | Description |
| --- | --- | --- |
| [ScrollSnap](https://github.com/Brkgng/ScrollSnap) | Cask | Capture and stitch scrolling screenshots (macOS 14+, Universal) |
| [iChm](https://github.com/vit9696/iChm) | Cask | CHM file reader |

> Third-party casks download official upstream releases and are maintained independently of their upstream projects.

## Install

Tap once:

```sh
brew tap lighghteeloo/tap
```

Then install any package:

```sh
# Casks
brew install --cask lighghteeloo/tap/per-window-ime
brew install --cask lighghteeloo/tap/signal-tray
brew install --cask lighghteeloo/tap/picnic
brew install --cask lighghteeloo/tap/scrollsnap
brew install --cask lighghteeloo/tap/ichm

# Formulae
brew install lighghteeloo/tap/charcoal-dict
brew install lighghteeloo/tap/blooming-blockery
brew install lighghteeloo/tap/bibilili-cache
```

## Upgrade

```sh
brew update
brew upgrade
```

## Uninstall

```sh
brew uninstall --cask lighghteeloo/tap/picnic
# or for a formula:
brew uninstall lighghteeloo/tap/charcoal-dict
```

Pass `--zap` to `brew uninstall --cask` only if you also want to remove an app's local preferences, caches, and saved data.
