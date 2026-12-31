cask "bosun-desktop" do
  version "0.1.18"
  sha256 "187322307f2f0a605ab7b1a0ad0acd8f25823c3b7d9f0eda9e68e31dc75102ea"

  url "https://github.com/bosun-hq/bosun/releases/download/v0.1.18/bosun-client-0.1.18-macos-arm64.zip"
  name "Bosun"
  desc "End-to-end encrypted native agent chat"
  homepage "https://github.com/bosun-hq/bosun"

  depends_on arch: :arm64
  app "Bosun.app"
end
