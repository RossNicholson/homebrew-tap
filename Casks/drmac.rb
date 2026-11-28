cask "drmac" do
  version "0.1.1"
  sha256 "f7f6f8e40de94c39345692da1b1675926a5f2451894b9a9dfbc3f0ebc2f230d0"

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
