cask "7zip-accent-dark" do
  version "1.0.0"
  sha256 "51cd3415a58e456b3a8ad8f7ae5cda7df7f056922683bf6bcdaa1c5ac4205f69"

  url "https://github.com/marekkijo/7zip-mac/releases/download/v#{version}/7-Zip-#{version}-accent-dark-lite.dmg"
  name "7-Zip"
  desc "Unofficial native GUI for the 7-Zip archiver, Accent Dark document icons"
  homepage "https://github.com/marekkijo/7zip-mac"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: ["7zip", "7zip-light", "7zip-dark", "7zip-classic", "7zip-accent", "7zip-accent-light", "7zip-accent-silver", "7zip-accent-midnight"]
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
