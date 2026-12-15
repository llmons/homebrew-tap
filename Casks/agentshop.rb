cask "agentshop" do
  version "0.1.2"
  sha256 "2563872137972ed93bb09dcbf16a9b057891d72b584760ce79c05bce73b2572f"

  url "https://github.com/llmons/homebrew-tap/releases/download/v#{version}/agentshop-#{version}-arm64.zip"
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
