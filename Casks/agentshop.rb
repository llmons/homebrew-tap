cask "agentshop" do
  version "0.1.1"
  sha256 "60d6399dd35e374046953b347489909da62b17699b8dd069aedfd410929d91f2"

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
