# botgarten/homebrew-tap

Homebrew casks for [HIDE](https://github.com/botgarten/hearthidea-ade) and
[Denkink](https://github.com/botgarten/denkink).

```bash
brew install --cask botgarten/tap/hearthidea-ade
brew upgrade --cask hearthidea-ade
```

```bash
brew install --cask botgarten/tap/denkink
brew upgrade --cask denkink
```

Installing by the full name trusts this one cask (Homebrew 6+ asks for trust on
non-official taps); `brew upgrade` works afterwards.

Apple Silicon, macOS 14 or later. The casks are updated automatically: a workflow
here looks for new releases once an hour.

**Note:** HIDE and Denkink are not notarized yet. The casks remove the quarantine flag
after installing so that macOS lets the apps start; the downloads are pinned by their
SHA-256 checksums.

`brew uninstall --zap denkink` leaves your drawings where they are, in
`~/Library/Application Support/Denkink`.
