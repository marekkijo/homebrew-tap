cask "7zip-accent" do
  version "1.0.0"
  sha256 "07cf778c80a6adbe42d99c262cd32508cc02f3811474b8b7f49301f7d6ac10b1"

  url "https://github.com/marekkijo/7zip-mac/releases/download/v#{version}/7-Zip-#{version}-accent-lite.dmg"
  name "7-Zip"
  desc "Unofficial native GUI for the 7-Zip archiver, Accent document icons"
  homepage "https://github.com/marekkijo/7zip-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: ["7zip", "7zip-light", "7zip-dark", "7zip-classic", "7zip-accent-light", "7zip-accent-dark", "7zip-accent-silver", "7zip-accent-midnight"]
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
