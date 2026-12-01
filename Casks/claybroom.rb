cask "claybroom" do
  version "0.1.13"
  sha256 "56994935472c8b0a07f37f47439df2c466a093b1d2cdce80c25fe61789304a29"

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
