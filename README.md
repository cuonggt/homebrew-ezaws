# homebrew-ezaws

The Homebrew tap for [EzAWS](https://ezaws.app) — a native macOS app for
managing AWS resources across 23 services.

```sh
brew tap cuonggt/ezaws
brew trust cuonggt/ezaws
brew install --cask ezaws
```

The middle step is not optional: Homebrew refuses to load a cask from a tap
outside its own repositories until you trust it, and says so rather than
installing anything. To trust this one cask instead of the whole tap, run
`brew trust --cask cuonggt/ezaws/ezaws`.

macOS 15 (Sequoia) or later, Apple silicon and Intel. Free to download; a
license unlocks the actions that change an account.

The app updates itself through Sparkle, so the cask is `auto_updates true` and
`brew upgrade` leaves it alone: an installed copy keeps itself current from the
same appcast `brew livecheck ezaws` reads.

`Casks/ezaws.rb` is a verbatim copy. The original is kept beside EzAWS's
release script, which bumps its version and checksum together out of the disk
image it has just published, and copied here unchanged — so the only thing to
check is that the two files are identical.
