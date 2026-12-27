cask "t3fleet" do
  version "0.3.6"
  sha256 "24d718b6ba6627b085c312396679474914d62348e1342b11d744310feaccb93d"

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
