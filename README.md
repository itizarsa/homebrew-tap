# Homebrew tap

Homebrew packages for [itizarsa](https://github.com/itizarsa) projects.

## Claudex

Claudex currently supports Apple silicon and macOS 14 Sonoma or newer.

    brew trust --cask itizarsa/tap/claudex
    brew install --cask itizarsa/tap/claudex

Claudex is self-signed, not notarized. The cask clears its quarantine flag, so it
opens without a Gatekeeper prompt.

Homebrew 7 requires explicit trust before loading third-party casks. Trust is
limited to Claudex, not every package in this tap.

Uninstall app:

    brew uninstall --cask claudex

## GitViber

A fork of GitViber trimmed to reviewing and git. Universal (Apple silicon and
Intel), macOS 13 Ventura or newer.

    brew trust --cask itizarsa/tap/gitviber
    brew install --cask itizarsa/tap/gitviber

Like Claudex, it's self-signed, not notarized, and the cask clears its quarantine
flag. It has no in-app updater; update it with:

    brew upgrade --cask itizarsa/tap/gitviber

Uninstall app:

    brew uninstall --cask gitviber

## Nook

Capture, Eisenhower tasks, day planner, and an inbox where coding agents ask
questions. Universal (Apple silicon and Intel), macOS 15 Sequoia or newer.

    brew trust --cask itizarsa/tap/nook
    brew install --cask itizarsa/tap/nook

It's ad-hoc signed, not notarized, and the cask clears its quarantine flag. It
has no in-app updater; update it with:

    brew upgrade --cask itizarsa/tap/nook

Uninstall app:

    brew uninstall --cask nook

## t3fleet

Menu bar app for remote T3 Code machines. Apple silicon, macOS 13 Ventura or newer.

    brew trust --cask itizarsa/tap/t3fleet
    brew install --cask itizarsa/tap/t3fleet

Ad-hoc signed, not notarized; the cask clears its quarantine flag. It also links the
`t3fleet` command line. No in-app updater; update it with:

    brew upgrade --cask itizarsa/tap/t3fleet
