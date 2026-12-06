cask "youshu" do
  version "0.1.0"
  sha256 "abeeb829d3affc23648e99215a4e5b4bf905cc9bd1caf97566e616b61ba3547d"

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
