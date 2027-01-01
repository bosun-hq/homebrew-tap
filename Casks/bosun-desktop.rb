cask "bosun-desktop" do
  version "0.1.21"
  sha256 "6637b12bd041341ad5c0b5f9c7e933f79f629bbaf04233c4867c3f9559d80330"

  url "https://github.com/bosun-hq/bosun/releases/download/v0.1.21/bosun-client-0.1.21-macos-arm64.zip"
  name "Bosun"
  desc "End-to-end encrypted native agent chat"
  homepage "https://github.com/bosun-hq/bosun"

  depends_on arch: :arm64
  app "Bosun.app"
end
