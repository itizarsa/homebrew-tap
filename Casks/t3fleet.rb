cask "t3fleet" do
  version "0.3.2"
  sha256 "c35f153aaabd8f3f50f22f0db947863509f9f31f11dce4f56c605be094be177a"

  url "https://github.com/itizarsa/t3fleet/releases/download/v#{version}/t3fleet_#{version}_aarch64.dmg"
  name "t3fleet"
  desc "Menu bar app for remote T3 Code machines on Boat and instabox"
  homepage "https://github.com/itizarsa/t3fleet"

  livecheck do
    url :url
    strategy :github_latest
  end

  # No in-app updater: `brew upgrade` brings new versions.
  auto_updates false
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "t3fleet.app"
  # The app binary doubles as a command line for hooks and scripts.
  binary "#{appdir}/t3fleet.app/Contents/MacOS/t3fleet"

  # Ad-hoc signed, not notarized. Clearing quarantine lets it open without the Gatekeeper prompt.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/t3fleet.app"], must_succeed: false
    # Running again after an upgrade, as apps with their own updater do. From launchd, a few
    # seconds later: brew ends what it starts, and LaunchServices finds no executable at once.
    run "/bin/launchctl", args: ["submit", "-l", "dev.t3fleet.reopen", "--", "/bin/sh", "-c",
                                 "sleep 3; /usr/bin/open -g '{{appdir}}/t3fleet.app'; " \
                                 "/bin/launchctl remove dev.t3fleet.reopen"],
        must_succeed: false
  end

  # Quit before an upgrade replaces it; postflight opens the new version.
  uninstall quit: "dev.t3fleet.app"

  zap trash: [
    "~/Library/Application Support/dev.t3fleet.app",
    "~/Library/Caches/dev.t3fleet.app",
    "~/Library/LaunchAgents/t3fleet.plist",
    "~/Library/Logs/dev.t3fleet.app",
    "~/Library/WebKit/dev.t3fleet.app",
  ]
end
