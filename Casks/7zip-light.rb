cask "7zip-light" do
  version "1.0.0"
  sha256 "8c88fa57ce82760f9c712bba630942c15a4a493903f60014e8006eeada1e466c"

  url "https://github.com/marekkijo/7zip-mac/releases/download/v#{version}/7-Zip-#{version}-light-lite.dmg"
  name "7-Zip"
  desc "Unofficial native GUI for the 7-Zip archiver, Light document icons"
  homepage "https://github.com/marekkijo/7zip-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: ["7zip", "7zip-dark", "7zip-classic", "7zip-accent", "7zip-accent-light", "7zip-accent-dark", "7zip-accent-silver", "7zip-accent-midnight"]
  depends_on macos: ">= :sonoma"
  depends_on formula: ["sevenzip", "unar"]

  app "7-Zip.app"

  zap trash: [
    "~/Library/Application Scripts/com.marekkijo.SevenZipManager.FinderExtension",
    "~/Library/Containers/com.marekkijo.SevenZipManager.FinderExtension",
    "~/Library/Preferences/com.marekkijo.SevenZipManager.plist",
    "~/Library/Saved Application State/com.marekkijo.SevenZipManager.savedState",
  ]
end
