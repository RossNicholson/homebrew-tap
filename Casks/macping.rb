cask "macping" do
  version "1.1.0"
  sha256 "1cfe18d6e41cb47cfadf6ca12c2ca0f317c76e21d482eea5e451c26ea23ece2f"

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
