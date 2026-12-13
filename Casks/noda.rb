cask "noda" do
  version "0.1.7"
  sha256 "7257f75f67f4ddcb3d776fb291814c519c9db6ea50f09ebd929b432e8a35f21f"

  url "https://github.com/woodti/noda/releases/download/v#{version}/Noda-#{version}-arm64.dmg"
  name "Noda"
  name "诺达画板"
  desc "Pure Swift local-first AI whiteboard & diagramming app for macOS"
  homepage "https://github.com/woodti/noda"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Noda.app"

  zap trash: [
    "~/Library/Caches/app.noda.mac",
    "~/Library/Preferences/app.noda.mac.plist",
    "~/Library/Saved Application State/app.noda.mac.savedState",
  ]
end
