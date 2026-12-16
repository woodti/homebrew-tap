cask "whisk" do
  version "0.1.5"
  sha256 "8bfd7ebf330b26f8760aa7a92d255e0750786622c3b9380fd5d2f17e2d56d5b2"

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
