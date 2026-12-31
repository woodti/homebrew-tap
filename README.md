# woodti Homebrew Tap

## TokenDiary · Token 日记

[TokenDiary](https://github.com/woodti/TokenDiary) tracks how many tokens you use in Claude Code, Codex, Antigravity and OpenCode, and how much quota is left. Requires macOS 26+ on Apple silicon.

```sh
brew install --cask woodti/tap/tokendiary
```

TokenDiary replaces QuotaBar. On macOS 13 to 15 you can still install the last QuotaBar release:

```sh
brew install --cask woodti/tap/quotabar
```

## Noda · 诺达画板

[Noda](https://github.com/woodti/noda) is a pure Swift, local-first, AI-native infinite whiteboard & diagramming app for macOS 26+.

```sh
brew install --cask noda
```

### Updating Noda (maintainers)

In the Noda repo, after building and notarizing the DMG (`NOTARIZE=1 NOTARY_PROFILE=<profile> VERSION=X.Y.Z ./scripts/build-dmg.sh`):

```sh
VERSION=X.Y.Z ./scripts/update-tap.sh
```

Then commit and push this repo.

## Jiffy · 吉菲动图

[Jiffy](https://woodui.com/jiffy/) turns a piece of your screen into a small, sharp GIF. Free, no watermark, no time limit. Requires macOS 26+.

```sh
brew install --cask woodti/tap/jiffy
```

## Linden · 林登思维导图

[Linden](https://woodui.com/linden/) is a free, open-source mind mapping app for Apple silicon Macs running macOS 26 or later. It supports English and Simplified Chinese.

```sh
brew install --cask woodti/tap/linden
```

Use **Linden → Check for Updates** to update an existing installation.

If Homebrew asks you to trust the cask, review [the definition](Casks/linden.rb), run `brew trust --cask woodti/tap/linden` and retry the install command.

The app includes a [Swift CLI](https://github.com/woodti/linden/blob/main/docs/CLI.md). Run `linden --help` or `linden schema` to get started.

## Berth · 泊斯终端

[Berth](https://github.com/woodti/berth) is a pure Swift, Liquid Glass SSH client and server workbench for Apple silicon Macs running macOS 26+.

```sh
brew install --cask woodti/tap/berth
```

## Shelf · 图床管家

[Shelf](https://github.com/woodti/shelf) is a pure Swift, Liquid Glass Aliyun OSS image manager built for Markdown writing and web image workflows, with built-in CLI (`shelf`) and MCP server. Requires macOS 26+ on Apple silicon.

```sh
brew install --cask woodti/tap/shelf
```
