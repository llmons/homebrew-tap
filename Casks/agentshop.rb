cask "agentshop" do
  version "0.1.5"
  sha256 "fe27e255ab9b1c7a629bf950b2b67bb8f9529a55374c292e1195b2e7377fa45f"

  url "https://github.com/llmons/homebrew-tap/releases/download/v#{version}/agentshop-#{version}-arm64.zip"
  name "AgentShop"
  desc "Read-only desktop quota aggregator for Trae, WorkBuddy and Qoder (CN and international)"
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
