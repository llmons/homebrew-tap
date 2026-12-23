cask "bisic" do
  version "0.9.1"
  sha256 "0e5bd2fe1a72871d170a0bb9dc775f797650bad7b3018110ce0423ef3c100634"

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
