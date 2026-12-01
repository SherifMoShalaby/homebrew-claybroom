cask "claybroom" do
  version "0.1.12"
  sha256 "4259e41a1802da7f35d644a3456b12e3082c4276d272666e06fb2afcbec4a322"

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
