# homebrew-ezaws

The Homebrew tap for [EzAWS](https://ezaws.app) — a native macOS app for
managing AWS resources across 23 services.

```sh
brew install --cask cuonggt/ezaws/ezaws
```

or, tapped first:

```sh
brew tap cuonggt/ezaws
brew install --cask ezaws
```

macOS 15 (Sequoia) or later, Apple silicon and Intel. Free to download; a
license unlocks the actions that change an account.

The app updates itself through Sparkle, so the cask is `auto_updates true` and
`brew upgrade` leaves it alone: an installed copy keeps itself current from the
same appcast `brew livecheck ezaws` reads.

`Casks/ezaws.rb` is a verbatim copy. The original is kept beside EzAWS's
release script, which bumps its version and checksum together out of the disk
image it has just published, and copied here unchanged — so the only thing to
check is that the two files are identical.
