cask "t3fleet" do
  version "0.3.4"
  sha256 "f3840fe7faa1d8b13932cd2ef84cf4cac16be37a32138b6ba2c5f855c1c02ce6"

  url "https://github.com/itizarsa/t3fleet/releases/download/v#{version}/t3fleet_#{version}_aarch64.dmg"
  name "t3fleet"
  desc "Menu bar app for remote T3 Code machines on Boat and instabox"
  homepage "https://github.com/itizarsa/t3fleet"

  livecheck do
    url :url
    strategy :github_latest
  end

  # No in-app updater: `brew upgrade` brings new versions, and the running app restarts into them.
  auto_updates false
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "t3fleet.app"
  # The app binary doubles as a command line for hooks and scripts.
  binary "#{appdir}/t3fleet.app/Contents/MacOS/t3fleet"

  # Ad-hoc signed, not notarized. Clearing quarantine lets it open without the Gatekeeper prompt.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/t3fleet.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/dev.t3fleet.app",
    "~/Library/Caches/dev.t3fleet.app",
    "~/Library/LaunchAgents/t3fleet.plist",
    "~/Library/Logs/dev.t3fleet.app",
    "~/Library/WebKit/dev.t3fleet.app",
  ]
end
