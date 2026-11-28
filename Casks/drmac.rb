cask "drmac" do
  version "1.0.0"
  sha256 "30aa6b154e5e9f37369a30e9dc4b9aecdddc71c336eb1bdb1d6544a720b13c69"

  url "https://github.com/RossNicholson/dr-mac/releases/download/v#{version}/DrMac-#{version}.dmg"
  name "Dr. Mac"
  desc "Antivirus scanner built on ClamAV"
  homepage "https://github.com/RossNicholson/dr-mac"

  depends_on macos: :sonoma

  app "Dr. Mac.app"

  uninstall quit: "com.rossnicholson.DrMac"

  zap trash: [
    "~/Library/Application Support/Dr. Mac",
    "~/Library/Caches/com.rossnicholson.DrMac",
    "~/Library/HTTPStorages/com.rossnicholson.DrMac",
    "~/Library/Preferences/com.rossnicholson.DrMac.plist",
    "~/Library/Saved Application State/com.rossnicholson.DrMac.savedState",
  ]
end
