# Homebrew Tap

## AgentShop

AgentShop aggregates the free quota of Trae CN, WorkBuddy (CodeBuddy CN), and Qoder CN with read-only queries, and can launch the three desktop clients.

```sh
brew tap llmons/tap
brew trust llmons/tap
brew install --cask agentshop
```

Starting with Homebrew 7, installing casks from a third-party tap requires running `brew trust` first.

Upgrade:

```sh
brew upgrade --cask agentshop
```

Uninstall:

```sh
brew uninstall --cask agentshop
# Optional: also remove local snapshots and logs
brew uninstall --zap --cask agentshop
```

Notes:

- The app is ad-hoc signed and not notarized by Apple. When installed via this tap, the cask automatically removes the quarantine attribute so the app opens normally. If you download the zip manually from the releases page, Gatekeeper may block it on first launch; run:
  ```sh
  xattr -dr com.apple.quarantine /Applications/AgentShop.app
  ```
- `--zap` does not delete the Qoder PAT from the Keychain. To remove it completely:
  ```sh
  security delete-generic-password -s "AgentShop:qoder-pat" -a qoder
  ```
