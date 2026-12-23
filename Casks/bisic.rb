cask "bisic" do
  version "0.9.2"
  sha256 "d4c1dc81e943b8fc951b1dc65398dad22274aee9ef1e5d85f6150b06855ea0fe"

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
