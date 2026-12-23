cask "nook" do
  version "0.2.1"
  sha256 "51a9f33ae30dc8c1d031a0fcf72104b81e60ef318923b94867b759341dd9099d"

  url "https://github.com/itizarsa/nook/releases/download/v#{version}/Nook-#{version}.zip"
  name "Nook"
  desc "Capture, Eisenhower tasks, day planner and an inbox for coding agents' questions"
  homepage "https://github.com/itizarsa/nook"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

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
