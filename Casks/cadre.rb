cask "cadre" do
  version "0.1.0"
  sha256 "6445a7f1930a31b20dc60d4d0e581147ab422a71ceb3b2441b379d5f05e7d04a"

  url "https://dl.woodui.com/cadre/Cadre-#{version}-arm64.dmg"
  name "Cadre"
  name "卡德员工"
  desc "Pure Swift, Liquid Glass AI Bot employee workbench for macOS"
  homepage "https://github.com/woodti/cadre"

  livecheck do
    url "https://dl.woodui.com/cadre/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Cadre.app"
  binary "#{appdir}/Cadre.app/Contents/Helpers/cadre"

  uninstall quit: "com.woodui.cadre"

  zap trash: [
    "~/Library/Application Support/Cadre",
    "~/Library/Caches/com.woodui.cadre",
    "~/Library/Preferences/com.woodui.cadre.plist",
    "~/Library/Saved Application State/com.woodui.cadre.savedState",
  ]
end
