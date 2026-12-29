cask "snaplog" do
  version "1.1.6"
  sha256 "9ead0e2ab792a6931131ed626783270fb8472c33cfe26a9f6febf99b9867d496"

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
