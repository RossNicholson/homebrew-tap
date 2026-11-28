cask "macping" do
  version "1.0.2"
  sha256 "1f7ac1bcdf0f2384d6c3727d5d51abd9caea9e6c62a556f9ba14f686074cc4fd"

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
