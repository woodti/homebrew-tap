cask "linden" do
  version "0.4.0"
  sha256 "bbceb13eb22b338b3b774b0ea6f6b17ffcc62571bd2f3962aebb2c85fad0a268"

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
  depends_on macos: ">= :tahoe"

  app "Linden.app"

  zap trash: [
    "~/Library/Caches/app.woodti.linden",
    "~/Library/Preferences/app.woodti.linden.plist",
    "~/Library/Saved Application State/app.woodti.linden.savedState",
  ]
end
