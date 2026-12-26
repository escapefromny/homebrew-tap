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
brew install --cask --no-quarantine escapefromny/tap/efny-terminal
```

Linux or macOS CLI binary:

```sh
brew install escapefromny/tap/efny-terminal
```

(The `--no-quarantine` flag avoids macOS Gatekeeper blocking the ad-hoc signed app bundle until Apple notarization is in place. If you ran without it, clear quarantine with `xattr -dr com.apple.quarantine "/Applications/EFNY Terminal.app"`.)
