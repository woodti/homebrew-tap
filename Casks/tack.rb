cask "tack" do
  version "0.1.0"
  sha256 "8e159b718509706d1d22fba5b08e148d41e9c382fe61088f906a9fd059a522e4"

  url "https://dl.woodui.com/tack/Tack-#{version}-arm64.dmg"
  name "Tack"
  name "塔克目标"
  desc "Native macOS local OKR tool built for frequently changing goals and effortless summaries"
  homepage "https://woodui.com/tack/"

  livecheck do
    url "https://dl.woodui.com/tack/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Tack.app"
  binary "#{appdir}/Tack.app/Contents/Helpers/tack"

  uninstall quit: "com.woodui.tack"

  zap trash: [
    "~/Library/Application Support/Tack",
    "~/Library/Caches/com.woodui.tack",
    "~/Library/Preferences/com.woodui.tack.plist",
    "~/Library/Saved Application State/com.woodui.tack.savedState",
  ]
end
