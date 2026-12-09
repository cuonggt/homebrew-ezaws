# The Homebrew cask for EzAWS.
#
# This copy is the source of truth, so that bumping it sits beside the release
# script that makes the disk image it describes. It is published, byte for
# byte, as Casks/ezaws.rb in https://github.com/cuonggt/homebrew-ezaws, which
# makes it
#
#   brew tap cuonggt/ezaws
#   brew trust cuonggt/ezaws
#   brew install --cask ezaws
#
# The trust step is Homebrew's, not ours: it refuses to load a cask from a tap
# outside its own repositories until told to, and says so instead of
# installing anything. Instructions that leave it out install nothing.
#
# A tap rather than homebrew-cask itself: there's no notability gate, the whole
# of it is yours, and it can be submitted upstream later once it has some
# history.
#
# Every release needs version and sha256 changed together. The checksum is of
# the published disk image, which is byte-for-byte the one the build makes:
#
#   shasum -a 256 build/release/EzAWS-<version>.dmg
#
# url points at the per-version address ezaws-web serves (releases.go), not
# at /release/osx/ezaws_latest: a cask pins a version to its checksum, and
# ezaws_latest serves whatever is newest, so the checksum would be wrong the
# moment the next release went out. The appcast pins the same per-version
# address, for the same reason: Sparkle checks the file it downloads against
# the signature and length in the item it read, and ezaws_latest would hand
# an app left on an older update notice the next version's disk image.
cask "ezaws" do
  version "1.31.0"
  sha256 "6544dc48fdb98a146bb4d82ab22d495e2f2667c8a2b4bbc35c18112b16ec435a"

  url "https://ezaws.app/release/osx/#{version}/EzAWS.dmg"
  name "EzAWS"
  desc "GUI for managing AWS resources"
  homepage "https://ezaws.app/"

  # The site's Sparkle appcast, which already says the newest version, so
  # `brew livecheck ezaws` and Homebrew's own bots need nothing maintained
  # for them.
  livecheck do
    url "https://ezaws.app/release/osx/appcast.xml"
    strategy :sparkle
  end

  # The app updates itself through Sparkle, so Homebrew is told to leave it
  # alone rather than reinstall over a copy that is already current. Without
  # this, every release makes `brew outdated` name EzAWS for an upgrade that
  # only re-downloads what Sparkle installed days ago.
  auto_updates true
  # A bare symbol is a minimum, not an exact match: Homebrew compares with >=
  # unless told otherwise, and the ">= :sequoia" spelling this replaces is
  # deprecated (MacOSRequirement.parse odeprecates it and names this form).
  depends_on macos: :sequoia

  app "EzAWS.app"

  # What the app itself leaves behind: its preferences, its caches and the
  # window state macOS keeps for it. Its licence key is in the Keychain,
  # which zap can't reach, and is removed by Unlink This Device in the app.
  #
  # ~/.aws is deliberately absent. Those are the credentials and profiles the
  # AWS CLI and every other tool read; they are the user's, not the app's,
  # and uninstalling a GUI must not take them.
  zap trash: [
    "~/Library/Caches/cuonggt.EzAWS",
    "~/Library/HTTPStorages/cuonggt.EzAWS",
    "~/Library/Preferences/cuonggt.EzAWS.plist",
    "~/Library/Saved Application State/cuonggt.EzAWS.savedState",
  ]
end
