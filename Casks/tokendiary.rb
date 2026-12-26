cask "tokendiary" do
  version "1.0.1"
  sha256 "8ebe512a005c2ece5ebe4213d0dd31a7aa6a5de963f97b11006fc9bd8cd9ca66"

  url "https://github.com/woodti/TokenDiary/releases/download/v#{version}/TokenDiary-#{version}-arm64.dmg"
  name "TokenDiary"
  name "Token 日记"
  desc "Token usage tracker for Claude Code, Codex, Antigravity and OpenCode"
  homepage "https://github.com/woodti/TokenDiary"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "TokenDiary.app"

  uninstall quit: "com.woodui.tokendiary"

  zap trash: [
    "~/Library/Application Support/TokenDiary",
    "~/Library/Caches/com.woodui.tokendiary",
    "~/Library/Preferences/com.woodui.tokendiary.plist",
  ]
end
