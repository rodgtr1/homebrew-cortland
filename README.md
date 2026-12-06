# homebrew-cortland

Homebrew tap for [Cortland](https://cortland.app/), a terminal built for AI
agents. macOS 13 or later, Apple silicon.

```sh
brew install --cask rodgtr1/cortland/cortland
```

The cask installs `Cortland.app` into `/Applications` and links `cortland-ctl`
onto your PATH. Cortland updates itself (Sparkle), so `brew upgrade` leaves it
alone unless you pass `--greedy`.

```sh
brew uninstall --cask cortland          # remove the app, keep your settings
brew uninstall --zap --cask cortland    # also remove settings, caches and logs
```

Prefer no Homebrew? `curl -fsSL https://cortland.app/install.sh | sh` does the
same install with a SHA-256 and code signature check.

## Keeping the cask current

`.github/workflows/bump-cask.yml` runs every 6 hours (and from the Actions tab
by hand). It runs `bin/bump-cask`, which reads the latest
[rodgtr1/cortland](https://github.com/rodgtr1/cortland/releases) release
(never a draft or a prerelease), downloads its `Cortland-<version>.dmg`,
computes the SHA-256, checks it against the release's `.sha256` when one is
published, and rewrites `version` and `sha256` in `Casks/cortland.rb`. The
workflow commits and pushes that to `main` with the built-in `GITHUB_TOKEN`.
When the cask is current it does nothing.

Run it locally the same way (needs `gh` signed in):

```sh
bin/bump-cask              # updates Casks/cortland.rb in place, no commit
```

## Checking the cask

```sh
brew style Casks/cortland.rb
brew audit --cask --online --strict rodgtr1/cortland/cortland
```
