cask "cortland" do
  version "0.14.0"
  sha256 "a051bec3519f2ba063c3a647013a005b56ee4867d13b57bdc040083a19eaa749"

  url "https://github.com/rodgtr1/cortland/releases/download/v#{version}/Cortland-#{version}.dmg"
  name "Cortland"
  desc "Terminal built for AI agents"
  homepage "https://cortland.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Cortland.app"
  binary "#{appdir}/Cortland.app/Contents/MacOS/cortland-ctl"

  zap trash: [
    "~/.config/cortland",
    "~/Library/Application Support/Cortland",
    "~/Library/Caches/app.cortland.terminal",
    "~/Library/HTTPStorages/app.cortland.terminal",
    "~/Library/HTTPStorages/app.cortland.terminal.binarycookies",
    "~/Library/Logs/Cortland",
    "~/Library/Preferences/app.cortland.terminal.plist",
    "~/Library/Saved Application State/app.cortland.terminal.savedState",
  ]
end
