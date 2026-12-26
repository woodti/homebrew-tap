cask "tokendiary" do
  version "1.0.0"
  sha256 "1e789d7fb02c40377475d159285b0476edc85b5607ce42868712f4826e962d98"

  url "https://github.com/woodti/TokenDiary/releases/download/v#{version}/TokenDiary-#{version}-arm64.dmg"
  name "TokenDiary"
  name "Token 日记"
  desc "Token usage tracker for Claude Code, Codex, Antigravity and OpenCode"
  homepage "https://github.com/woodti/TokenDiary"

  livecheck do
    url :url
    strategy :github_latest
  end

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
