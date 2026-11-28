cask "taurine" do
  version "1.1.1"
  sha256 "e8aa81770d97bdda41a9ebeb03c639b4ff646f01848e9ecc663b07221f82ef85"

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
