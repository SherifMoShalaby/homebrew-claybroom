cask "claybroom" do
  version "0.1.8"
  sha256 "d3706331e5d46082f370b29acb1adc86b66180c733e659ca6f74c81a5d48e3fc"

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
