cask "snaplog" do
  version "1.0,fe493d9"
  sha256 "00e113cbce6b1099264b1af2fe0259a875b697ddbff8f4f73564d53b2ace2b89"

  url "https://github.com/kchristidis/snaplog-releases/releases/download/v#{version.csv.first}-#{version.csv.second}/Snaplog-#{version.csv.first}-#{version.csv.second}.dmg"
  name "Snaplog"
  desc "Screenshot tool that saves the text and source of every capture"
  homepage "https://kostas.net/snaplog/"

  livecheck do
    url "https://github.com/kchristidis/snaplog-releases/releases/latest/download/appcast.xml"
    strategy :sparkle do |item|
      match = item.url&.match(/Snaplog-(\d+(?:\.\d+)+)-(\h{7})\.dmg/i)
      "#{match[1]},#{match[2]}" if match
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
