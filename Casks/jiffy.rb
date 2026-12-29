cask "jiffy" do
  version "0.2.0"
  sha256 "a555ee627d30bfd67f55acd884d176d9339eba68cbbc0befac9be10d9a788592"

  url "https://github.com/woodti/jiffy/releases/download/v#{version}/Jiffy-#{version}-arm64.dmg"
  name "Jiffy"
  name "吉菲动图"
  desc "Screen recorder that makes small, sharp GIFs"
  homepage "https://woodui.com/jiffy/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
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
