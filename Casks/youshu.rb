cask "youshu" do
  version "0.1.0"
  sha256 "1f69614ab8d0765767551f7034c849dbdab7a90e92c967566bdf0ca89eb472d7"

  url "https://github.com/woodti/youshu/releases/download/v#{version}/Youshu-#{version}-arm64.dmg"
  name "Youshu"
  name "有数"
  desc "Local-first AI personal wealth & bookkeeping app for Apple Silicon Macs"
  homepage "https://github.com/woodti/youshu"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Youshu.app"
  binary "#{appdir}/Youshu.app/Contents/MacOS/youshu-cli", target: "youshu"

  zap trash: [
    "~/Library/Application Support/Youshu",
    "~/Library/Preferences/app.youshu.mac.plist",
    "~/Library/Saved Application State/app.youshu.mac.savedState",
  ]

  caveats <<~EOS
    The `youshu` CLI is installed too. Configure DeepSeek API in ~/.env:
      DEEPSEEK_API="sk-your-key"
  EOS
end
