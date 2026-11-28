cask "taurine" do
  version "1.0.0"
  sha256 "e4c49abd8cd2491fc5d4767bcafd0a4f29370a4a6546af0b1bcc4fb68ae4a76e"

  url "https://github.com/RossNicholson/taurine/releases/download/v#{version}/Taurine-#{version}.dmg"
  name "Taurine"
  desc "Menu bar app that keeps your Mac awake, with timers, triggers and closed-lid mode"
  homepage "https://github.com/RossNicholson/taurine"

  depends_on macos: :sonoma

  app "Taurine.app"
  binary "#{appdir}/Taurine.app/Contents/Helpers/taurine"

  uninstall launchctl: "com.rossnicholson.Taurine.Helper",
            quit:      "com.rossnicholson.Taurine"

  zap trash: [
    "~/Library/Application Support/Taurine",
    "~/Library/Caches/com.rossnicholson.Taurine",
    "~/Library/HTTPStorages/com.rossnicholson.Taurine",
    "~/Library/Preferences/com.rossnicholson.Taurine.plist",
  ]
end
