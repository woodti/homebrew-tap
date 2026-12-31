cask "shelf" do
  version "0.1.0"
  sha256 "a6d3d7b0136dc49f2e0542e239e55e8a35f63aeccbc0a1e6ccd70995e71f3659"

  url "https://github.com/woodti/shelf/releases/download/v#{version}/Shelf-#{version}-arm64.dmg"
  name "Shelf"
  name "图床管家"
  desc "Pure Swift, Liquid Glass Aliyun OSS image manager for Markdown and web workflows"
  homepage "https://github.com/woodti/shelf"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Shelf.app"
  binary "#{appdir}/Shelf.app/Contents/Helpers/shelf"

  uninstall quit: "app.shelf.mac"

  zap trash: [
    "~/Library/Application Support/Shelf",
    "~/Library/Caches/app.shelf.mac",
    "~/Library/Preferences/app.shelf.mac.plist",
    "~/Library/Saved Application State/app.shelf.mac.savedState",
  ]
end
