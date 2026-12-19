cask "linden" do
  version "0.7.0"
  sha256 "a9b2c1b8158f975db962b932e1956fbd027d5e2a3c39afe6b2baf56550b5b349"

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
