# Bosun Homebrew Tap

Official [Homebrew](https://brew.sh) tap for [Bosun](https://github.com/bosun-hq/bosun).

## Install Bosun CLI & Daemon

Supports Apple Silicon macOS (`arm64`) and Linux (`x86_64`):

```sh
brew install bosun-hq/tap/bosun
```

### Connect a machine

Open **Connect a machine** in Bosun and run the generated one-time invite command, or run:

```sh
# macOS (Apple Silicon)
bosun join --invite <INVITE_LOCATOR> --relay '<RELAY_ORIGIN>'
bosun service install --bin "$(brew --prefix bosun)/bin/bosun"

# Linux (x86_64)
bosun join --invite <INVITE_LOCATOR> --relay '<RELAY_ORIGIN>'
bosun service install --headless --bin "$(brew --prefix bosun)/bin/bosun"
```

### Upgrade

```sh
brew upgrade bosun-hq/tap/bosun
# Refresh the registered service if you previously installed with a versioned Cellar path:
bosun service install --bin "$(brew --prefix bosun)/bin/bosun"
```

### Uninstall

Stop and remove the background service before uninstalling the formula:

```sh
bosun service uninstall
brew uninstall bosun-hq/tap/bosun
```

## Install Bosun Desktop (macOS Apple Silicon)

Developer ID signed and notarized macOS desktop app:

```sh
brew install --cask bosun-hq/tap/bosun-desktop
```

## Install without Homebrew (`curl`)

For machines without Homebrew (macOS Apple Silicon or Linux x86_64), use the verified release installer (`SHA-256` checked against `SHA256SUMS`):

```sh
(tmp=$(mktemp) && trap 'rm -f "$tmp"' EXIT && curl -fsSL --proto '=https' --proto-redir '=https' 'https://github.com/bosun-hq/bosun/releases/latest/download/install.sh' -o "$tmp" && sh "$tmp" --skip-join) && ~/.local/bin/bosun join --invite <INVITE_LOCATOR> --relay '<RELAY_ORIGIN>'
```

## Verification

All downloads point to official [Bosun GitHub Releases](https://github.com/bosun-hq/bosun/releases) and are verified by SHA-256 checksums published in `SHA256SUMS`.
