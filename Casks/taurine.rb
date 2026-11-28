cask "taurine" do
  version "1.1.3"
  sha256 "ef97a684e71f21dd094a921ee19a05ff018c6c89e3b17049c51de8ea732a767e"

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
