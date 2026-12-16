cask "noda" do
  version "0.2.0"
  sha256 "24c41aeef2a2b343d09047cdefb86aa205e8e838665a8213c6e8e0c01de1cafb"

  url "https://github.com/woodti/noda/releases/download/v#{version}/Noda-#{version}-arm64.dmg"
  name "Noda"
  name "诺达画板"
  desc "Native macOS whiteboard & diagramming app with CLI for Claude Code and Codex"
  homepage "https://github.com/woodti/noda"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Noda.app"
  binary "#{appdir}/Noda.app/Contents/Helpers/noda"

  zap trash: [
    "~/Library/Caches/app.noda.mac",
    "~/Library/Preferences/app.noda.mac.plist",
    "~/Library/Saved Application State/app.noda.mac.savedState",
  ]
end
