cask "nook" do
  version "0.3.0"
  sha256 "96cf4192b405205bac29e7f9c58b247b347f24f23a54093bb75c13ff7eaa6fb3"

  url "https://github.com/itizarsa/nook/releases/download/v#{version}/Nook-#{version}.zip"
  name "Nook"
  desc "Capture, Eisenhower tasks, day planner and notes, with an inbox agents can capture into"
  homepage "https://github.com/itizarsa/nook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

  app "Nook.app"

  # Nook is ad-hoc signed, not notarized. Clearing quarantine lets it open without
  # the Gatekeeper prompt.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Nook.app"], must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/Nook",
    "~/Library/Caches/dev.itizarsa.nook.mac",
    "~/Library/HTTPStorages/dev.itizarsa.nook.mac",
    "~/Library/Preferences/dev.itizarsa.nook.mac.plist",
    "~/Library/Saved Application State/dev.itizarsa.nook.mac.savedState",
    "~/Library/WebKit/dev.itizarsa.nook.mac",
  ]
end
