cask "bosun-desktop" do
  version "0.1.17"
  sha256 "e8e04a61c58bdca43189e6cc905027cda5de669b458487ab3a3393d3473da63e"

  url "https://github.com/bosun-hq/bosun/releases/download/v0.1.17/bosun-client-0.1.17-macos-arm64.zip"
  name "Bosun"
  desc "End-to-end encrypted native agent chat"
  homepage "https://github.com/bosun-hq/bosun"

  depends_on arch: :arm64
  app "Bosun.app"
end
