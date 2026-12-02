cask "claybroom" do
  version "0.1.15"
  sha256 "0d32af516c338becc5f73a642893854e3828ae5939796f55f5703e5f49eb35b4"

  url "https://github.com/SherifMoShalaby/claybroom/releases/download/v#{version}/Claybroom-v#{version}.dmg"
  name "Claybroom"
  desc "Free, open-source disk cleaner"
  homepage "https://github.com/SherifMoShalaby/claybroom"

  depends_on :macos

  app "Claybroom.app"

  uninstall launchctl: "io.github.claybroom.schedule"

  zap trash: [
    "~/Library/Application Support/Claybroom",
    "~/Library/LaunchAgents/io.github.claybroom.schedule.plist",
    "~/Library/Services/Find duplicates with Claybroom.workflow",
  ]
end
