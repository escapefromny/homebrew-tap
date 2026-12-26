# homebrew-tap

Homebrew formulae and casks for [EscapeFromNY](https://github.com/escapefromny).

## Install

```sh
brew tap escapefromny/tap
brew trust escapefromny/tap
```

### EFNY Terminal

macOS (`.app` bundle in `/Applications` plus `efny-terminal` on `PATH`):

```sh
brew install --cask escapefromny/tap/efny-terminal
xattr -dr com.apple.quarantine "/Applications/EFNY Terminal.app"
```

Linux or macOS CLI binary:

```sh
brew install escapefromny/tap/efny-terminal
```

(The `xattr` step clears macOS Gatekeeper quarantine on the ad-hoc signed app bundle until Apple notarization is in place.)
