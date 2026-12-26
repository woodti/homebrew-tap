cask "noda" do
  version "0.2.4"
  sha256 "7485ed0862475c8942191b7ec59c2afba351d956afaf6f18f0338672d5d71a3f"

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
