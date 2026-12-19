cask "jiffy" do
  version "0.1.0"
  sha256 "25f5f67aa0dce58831e6c20552c0e653c5342d6cead7b7d572dcf83fca649d79"

  url "https://github.com/woodti/jiffy/releases/download/v#{version}/Jiffy-#{version}-arm64.dmg",
      verified: "github.com/woodti/jiffy/"
  name "Jiffy"
  name "吉菲动图"
  desc "Screen recorder that makes small, sharp GIFs"
  homepage "https://woodui.com/jiffy/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Jiffy.app"
  binary "#{appdir}/Jiffy.app/Contents/MacOS/jiffy-cli"

  uninstall quit: "com.woodui.jiffy"

  zap trash: [
    "~/Library/Application Support/Jiffy",
    "~/Library/Caches/com.woodui.jiffy",
    "~/Library/Preferences/com.woodui.jiffy.plist",
  ]
end
