cask "snaplog" do
  version "1.0.2"
  sha256 "06262258317627e9601471f4600ad984aa8bca57a8c60e1c2784a37478407a3e"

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
