cask "snaplog" do
  version "1.0,2"
  sha256 "f1b0d71c84b01b4aef17f7f477ee302c950d1b3ed1be09244d55d45f517e9aca"

  url "https://github.com/kchristidis/snaplog-releases/releases/download/v#{version.csv.first}-#{version.csv.second}/Snaplog-#{version.csv.first}-#{version.csv.second}.dmg",
      verified: "github.com/kchristidis/snaplog-releases/"
  name "Snaplog"
  desc "Screenshot tool that saves the text and source of every capture"
  homepage "https://kostas.net/snaplog/"

  livecheck do
    url "https://github.com/kchristidis/snaplog-releases/releases/latest/download/appcast.xml"
    strategy :sparkle do |item|
      "#{item.short_version},#{item.version}"
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Snaplog.app"
  binary "#{appdir}/Snaplog.app/Contents/Resources/bin/snaplog"

  uninstall early_script: {
              executable:   "#{appdir}/Snaplog.app/Contents/MacOS/Snaplog",
              args:         ["--unregister-login-item"],
              must_succeed: false,
            },
            quit:         "dev.snaplog.Snaplog",
            script:       {
              executable:   "#{appdir}/Snaplog.app/Contents/MacOS/Snaplog",
              args:         ["--restore-system-screenshot-shortcut"],
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Caches/dev.snaplog.Snaplog",
    "~/Library/HTTPStorages/dev.snaplog.Snaplog",
    "~/Library/Logs/Snaplog",
    "~/Library/Preferences/dev.snaplog.Snaplog.plist",
  ]
end
