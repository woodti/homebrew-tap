cask "berth" do
  version "0.1.0"
  sha256 "acf3992ff31cedd1a94ea1863f7c097b3524ce839aa1e1f28375a3acbc8c5717"

  url "https://dl.woodui.com/berth/Berth-#{version}-arm64.dmg"
  name "Berth"
  name "泊斯终端"
  desc "Pure Swift, Liquid Glass SSH client and server workbench for macOS"
  homepage "https://github.com/woodti/berth"

  livecheck do
    url "https://dl.woodui.com/berth/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Berth.app"
  binary "#{appdir}/Berth.app/Contents/Helpers/berth"

  uninstall quit: "com.woodui.berth"

  zap trash: [
    "~/Library/Application Support/Berth",
    "~/Library/Caches/com.woodui.berth",
    "~/Library/Preferences/com.woodui.berth.plist",
    "~/Library/Saved Application State/com.woodui.berth.savedState",
  ]
end
