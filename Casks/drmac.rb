cask "drmac" do
  version "0.1.0"
  sha256 "092072060c65488bfa74a087fde155106f8d613b40c4b1cf667d6693fd60e738"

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
