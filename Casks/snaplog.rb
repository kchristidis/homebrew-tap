cask "snaplog" do
  version "1.1.1"
  sha256 "82ebe1226ff8fc021a62df346a0dce2fc2b0ad80dece2aff0b53d5e2acde7350"

  url "https://github.com/kchristidis/snaplog-releases/releases/download/v#{version}/Snaplog-#{version}.dmg"
  name "Snaplog"
  desc "Screenshot tool that saves the text and source of every capture"
  homepage "https://kostas.net/snaplog/"

  livecheck do
    url "https://github.com/kchristidis/snaplog-releases/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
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
