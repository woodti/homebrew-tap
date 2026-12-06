cask "piko" do
  version "0.4.1"
  sha256 "0253f2843298adc990fde448565d1ce1fdc3f812b2b37d0ae0237ef00d342d34"

  url "https://github.com/woodti/piko/releases/download/v#{version}/Piko-#{version}-arm64.dmg"
  name "Piko"
  name "派格"
  desc "Local-first AI spreadsheet-database with a CLI and MCP server"
  homepage "https://github.com/woodti/piko"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Piko.app"
  binary "#{appdir}/Piko.app/Contents/Helpers/piko"

  zap trash: [
    "~/Library/Application Support/Piko",
    "~/Library/Preferences/app.piko.mac.plist",
    "~/Library/Saved Application State/app.piko.mac.savedState",
  ]

  caveats <<~EOS
    Piko is not notarized by Apple yet, so macOS blocks the app and the
    `piko` command until you allow them. Either run:
      xattr -dr com.apple.quarantine #{appdir}/Piko.app
    or open Piko once and click "Open Anyway" in
    System Settings → Privacy & Security.

    The `piko` command is installed too. Connect an agent with:
      claude mcp add piko -- piko mcp
  EOS
end
