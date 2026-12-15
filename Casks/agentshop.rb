cask "agentshop" do
  version "0.1.4"
  sha256 "86ff713884405974adceaf7628955f806b3cbb814f4493010350554c920435d3"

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
