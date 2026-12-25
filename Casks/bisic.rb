cask "bisic" do
  version "0.16.2"
  sha256 "05deda8e6df2e06af7e02464c193927a36a5db779e3b144ba3794d0fa4dfb98d"

  url "https://github.com/llmons/homebrew-tap/releases/download/bisic-v#{version}/bisic-#{version}-arm64.dmg"
  name "bisic"
  desc "Bilibili favorites audio player"
  homepage "https://github.com/llmons/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "bisic.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/bisic.app"],
        writable_paths: ["{{appdir}}/bisic.app"]
  end

  uninstall quit: "dev.llmons.bisic"

  zap trash: [
    "~/Library/Application Support/bisic",
    "~/Library/Caches/bisic",
  ]
end
