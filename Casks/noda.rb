cask "noda" do
  version "0.2.1"
  sha256 "b0ecee4fa9502cdc976606e7fada17c898541456459927ee8ef6fb18b431b3fb"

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
