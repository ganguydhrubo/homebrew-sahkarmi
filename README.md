# Sahkarmi for Mac, with Homebrew

[Sahkarmi](https://sahkarmi.site) is a free, open-source desktop app: a team of AI coworkers for any business.

## Install

```sh
brew install --cask ganguydhrubo/sahkarmi/sahkarmi
```

Works on Apple Silicon (M1 to M4) and Intel Macs, macOS 12 or later. Homebrew picks the right file for your Mac.

## Update

```sh
brew upgrade --cask sahkarmi
```

## Remove

```sh
brew uninstall --cask sahkarmi
```

Add `--zap` to also delete your Sahkarmi data.

## Good to know

- The app is not notarised by Apple yet. A copy downloaded by hand asks you once to allow it (System Settings > Privacy & Security > Open Anyway). The Homebrew install does this step for you.
- Every file is built by GitHub Actions from the public source: <https://github.com/ganguydhrubo/Sahkarmi/releases>. The cask checks the SHA-256 of the download.
- This tap updates itself when a new Sahkarmi release has its Mac files (see `.github/workflows/update.yml`), and each update is installed and opened on real Mac machines before you get it.
- Help: <https://t.me/dhruboG>
