cask "bisic" do
  version "0.7.0"
  sha256 "fbddbe3ea767d87a31ee5386945dba648ab8a42c38353d60bc39487511acdd4f"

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
