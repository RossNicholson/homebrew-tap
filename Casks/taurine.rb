cask "taurine" do
  version "1.1.2"
  sha256 "6770b1d9b3a648c6b2b2045e7a8c66651382fd0b133f6ae68fec8f2d2b5fdc07"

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
