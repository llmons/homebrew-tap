cask "bisic" do
  version "0.10.0"
  sha256 "c1a4c06beddab0f680c523d7c2f5d61f606cf29f5b6084c41616b5fa0846f756"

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
