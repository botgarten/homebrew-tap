# botgarten/homebrew-tap

Homebrew casks for [HearthIDEA ADE](https://github.com/botgarten/hearthidea-ade).

```bash
brew install --cask botgarten/tap/hearthidea-ade
brew upgrade --cask hearthidea-ade
```

Installing by the full name trusts this one cask (Homebrew 6+ asks for trust on
non-official taps); `brew upgrade` works afterwards.

Apple Silicon, macOS 14 or later. The cask is updated automatically by the
HearthIDEA ADE release workflow.

**Note:** HearthIDEA ADE is not notarized yet. The cask removes the quarantine flag
after installing so that macOS lets the app start; the download is pinned by its
SHA-256 checksum.
