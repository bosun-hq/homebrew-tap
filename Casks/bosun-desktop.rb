cask "bosun-desktop" do
  version "0.1.13"
  sha256 "14d65c25f112f1960ded3960e21a9f93748f8e8794b05475a6dc427f17b84260"

  url "https://github.com/bosun-hq/bosun/releases/download/v0.1.13/bosun-client-0.1.13-macos-arm64.zip"
  name "Bosun"
  desc "End-to-end encrypted native agent chat"
  homepage "https://github.com/bosun-hq/bosun"

  depends_on arch: :arm64
  app "Bosun.app"
end
