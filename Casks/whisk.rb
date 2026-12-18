cask "whisk" do
  version "0.1.9"
  sha256 "335b6f21bed2941b7c1df2b6b12fc6c04f1c4fe7d640bad95813612ea52f969e"

  url "https://github.com/woodti/whisk/releases/download/v#{version}/Whisk-#{version}-arm64.dmg"
  name "Whisk"
  name "轻扫清理"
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
