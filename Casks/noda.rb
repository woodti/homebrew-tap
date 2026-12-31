cask "noda" do
  version "0.2.5"
  sha256 "961e3700d6e6f3f2f46aad863aee5c1bbfa933e219bfd68113cb5a5a83108dff"

  url "https://github.com/woodti/noda/releases/download/v#{version}/Noda-#{version}-arm64.dmg"
  name "Noda"
  name "诺达画板"
  desc "Native whiteboard and diagramming app with CLI for Claude Code and Codex"
  homepage "https://github.com/woodti/noda"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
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
