cask "macping" do
  version "1.1.1"
  sha256 "04eeec6995050484764ec8d5108941cf6beba12c91568d1e93d7d87d4e4e9445"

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
