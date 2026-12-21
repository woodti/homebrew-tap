cask "whisk" do
  version "0.1.11"
  sha256 "743002d0af2cc29f4767cba7fd3af5b800b1b4dadefeab5bd5e82e63a4d3c5f4"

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
