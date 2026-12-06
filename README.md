# woodti Homebrew Tap

Native macOS apps for Apple Silicon Macs.

```sh
brew tap woodti/tap
```

## QuotaBar

A native macOS menu bar monitor for Codex and Claude Code usage.

```sh
brew install --cask quotabar
```

## Piko · 派格

[Piko](https://github.com/woodti/piko) is a local-first AI spreadsheet-database with a CLI and MCP server.

```sh
# The app, with the `piko` command
brew install --cask piko

# Only the `piko` command (CLI + MCP server), built from source
brew install piko-cli
```

Pick one: both install a `piko` command.

Piko isn't notarized yet, so it can't go into the official Homebrew cask repository. After installing the cask, allow it once, or macOS blocks the app and the `piko` command:

```sh
xattr -dr com.apple.quarantine /Applications/Piko.app
```

The `piko-cli` formula is built on your Mac and needs no extra step.

### Updating Piko (maintainers)

In the Piko repo, after tagging `vX.Y.Z` and building the DMG:

```sh
./scripts/update-tap.sh          # rewrites version, sha256 and revision here
```

Then commit and push this repo.
