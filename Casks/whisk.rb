cask "whisk" do
  version "0.1.3"
  sha256 "40f3d80f194e9473cca541be02ad815a49361805d0254294b0d91933da4c2390"

  url "https://github.com/woodti/whisk/releases/download/v#{version}/Whisk-#{version}-arm64.dmg"
  name "Whisk"
  name "轻扫"
  desc "Open-source native Mac cleaner that explains what is safe to delete with AI"
  homepage "https://woodui.com/whisk/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Whisk.app"
  binary "#{appdir}/Whisk.app/Contents/Helpers/whisk"

  zap trash: [
    "~/Library/Application Support/Whisk",
    "~/Library/Caches/app.whisk.mac",
    "~/Library/Preferences/app.whisk.mac.plist",
    "~/Library/Saved Application State/app.whisk.mac.savedState",
  ]
end
