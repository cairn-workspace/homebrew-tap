# Homebrew Tap for Cairn

Official Homebrew tap for the [Cairn](https://cairne.org) native desktop app (`nsh-preview` channel).

## Install

```bash
brew tap cairn-workspace/tap
HOMEBREW_CASK_OPTS="--no-quarantine" brew install --cask cairn
```

> **Note:** Preview builds are currently ad-hoc signed while awaiting Apple notarization. Passing `--no-quarantine` prevents Gatekeeper from blocking the first launch. If macOS still warns, run:
> ```bash
> xattr -cr /Applications/Cairn.app
> ```

## Updates

- `Casks/cairn.rb` is automatically synced every 6 hours from `nsh-preview/latest.json` by a GitHub Actions workflow inside this repository (zero PAT required).
- The app also enables `auto_updates true` and checks for updates in-app.

To upgrade via Homebrew:

```bash
brew upgrade --cask cairn-workspace/tap/cairn
```
