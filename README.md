# Homebrew Tap

Personal Homebrew tap for llmons apps.

## bisic

bisic is a desktop audio player for Bilibili favorites. It plays videos in your
favorite folders as audio and is available for macOS on Apple silicon.

```sh
brew tap llmons/tap
brew trust llmons/tap
brew install --cask bisic
```

Starting with Homebrew 7, installing casks from a third-party tap requires
running `brew trust` first.

Upgrade:

```sh
brew upgrade --cask bisic
```

Uninstall:

```sh
brew uninstall --cask bisic
# Optional: also remove configuration and cache
brew uninstall --zap --cask bisic
```

Notes:

- Requires macOS 13 Ventura or later and an Apple silicon Mac.
- The app is ad-hoc signed and not notarized by Apple. When installed via this
  tap, the cask automatically removes the quarantine attribute so the app opens
  normally. If you download the DMG manually from the releases page, Gatekeeper
  may block it on first launch; run:
  ```sh
  xattr -dr com.apple.quarantine /Applications/bisic.app
  ```
- Development builds are separate (`bisic Dev.app`) and use their own
  configuration and cache directories, so they can coexist with this stable
  version.
