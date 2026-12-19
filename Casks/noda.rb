cask "noda" do
  version "0.2.2"
  sha256 "235dc7483164ad0b2716bd8ff2623fc5b91cc32536a5e73822c4bac5a87759dc"

  url "https://github.com/woodti/noda/releases/download/v#{version}/Noda-#{version}-arm64.dmg"
  name "Noda"
  name "诺达画板"
  desc "Native whiteboard and diagramming app with CLI for Claude Code and Codex"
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
