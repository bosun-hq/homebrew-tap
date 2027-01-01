cask "bosun-desktop" do
  version "0.1.20"
  sha256 "bcafa4db40b312853b941b47f7ca0c86fa7e61a8b92c32414de4d0a63d06deb2"

  url "https://github.com/bosun-hq/bosun/releases/download/v0.1.20/bosun-client-0.1.20-macos-arm64.zip"
  name "Bosun"
  desc "End-to-end encrypted native agent chat"
  homepage "https://github.com/bosun-hq/bosun"

  depends_on arch: :arm64
  app "Bosun.app"
end
