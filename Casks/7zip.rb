cask "7zip" do
  version "0.1.0-test1"
  sha256 "bf9cb4822a494ccc4e0a0d2b1aaa1f9a3add70d6b54c748ccac20eedf5503936"

  url "https://github.com/marekkijo/7zip-mac/releases/download/v#{version}/7-Zip-graphite-lite.dmg"
  name "7-Zip"
  desc "Unofficial native GUI for the 7-Zip archiver"
  homepage "https://github.com/marekkijo/7zip-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: ["7zip-light", "7zip-dark", "7zip-classic", "7zip-accent", "7zip-accent-light", "7zip-accent-dark", "7zip-accent-silver", "7zip-accent-midnight"]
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
