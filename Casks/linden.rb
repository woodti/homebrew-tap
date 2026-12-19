cask "linden" do
  version "0.6.0"
  sha256 "b207b6d8b58752a365cb826d0b84fff9493948dc26dcf3e5edaa8fb89646914c"

  url "https://github.com/woodti/linden/releases/download/v#{version}/Linden-#{version}-arm64.dmg"
  name "Linden"
  name "林登思维导图"
  desc "Keyboard-driven mind mapping with local storage and optional AI suggestions"
  homepage "https://woodui.com/linden/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Linden.app"
  binary "#{appdir}/Linden.app/Contents/Helpers/linden"

  zap trash: [
    "~/Library/Caches/app.woodti.linden",
    "~/Library/Preferences/app.woodti.linden.plist",
    "~/Library/Saved Application State/app.woodti.linden.savedState",
  ]
end
