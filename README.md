# Homebrew tap for Notch Studio

```bash
brew install --cask dark-shaun/tap/notch-studio
```

[Notch Studio](https://github.com/Dark-Shaun/NotchStudio) is a free, open-source Mac app for
designing your own MacBook notch island. macOS 14 or later, Apple Silicon and Intel.

The app isn't notarized yet, so macOS asks you to confirm it the first time: open it once, then
click **Open Anyway** in System Settings → Privacy & Security. Homebrew prints these steps after
installing.

Update with `brew upgrade --cask notch-studio`. Remove with `brew uninstall --cask notch-studio`
(add `--zap` to also delete its settings).
