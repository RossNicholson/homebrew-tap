cask "macping" do
  version "1.0.1"
  sha256 "72f634a697f0009bc240b1c60363fe36dd88c53673d0169c89b730a88973846f"

  url "https://github.com/RossNicholson/macping/releases/download/v#{version}/MacPing-#{version}.dmg"
  name "MacPing"
  desc "Ping many hosts at once, with port checks, traceroute and a menu bar view"
  homepage "https://github.com/RossNicholson/macping"

  depends_on macos: :sonoma

  app "MacPing.app"

  uninstall quit: "com.rossnicholson.MacPing"

  zap trash: [
    "~/Library/Application Support/MacPing",
    "~/Library/Caches/com.rossnicholson.MacPing",
    "~/Library/HTTPStorages/com.rossnicholson.MacPing",
    "~/Library/Logs/MacPing",
    "~/Library/Preferences/com.rossnicholson.MacPing.plist",
  ]
end
