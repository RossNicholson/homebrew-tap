cask "drmac" do
  version "1.0.1"
  sha256 "d1a7004069bba57022f23a7465af7f92988c3d32de677f4fb6f28e03e6dbb22b"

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
