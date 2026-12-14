cask "agentshop" do
  version "0.1.0"
  sha256 "ec995d73d419bbe7f069055b220d7d0116b86857382135ff8219c014e67aac35"

  url "https://github.com/llmons/homebrew-tap/releases/download/v#{version}/agentshop-#{version}-arm64.dmg"
  name "AgentShop"
  desc "Read-only desktop quota aggregator for Trae CN, WorkBuddy and Qoder CN"
  homepage "https://github.com/llmons/homebrew-tap"

  depends_on macos: :ventura

  app "AgentShop.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/AgentShop.app"],
        writable_paths: ["{{appdir}}/AgentShop.app"]
  end

  uninstall quit: "dev.llmons.agentshop"

  zap trash: [
    "~/Library/Application Support/AgentShop",
    "~/Library/Logs/AgentShop",
  ]
end
