cask "bosun-desktop" do
  version "0.1.19"
  sha256 "d2e14bad75938938672ac28909ed365b7723ffafe634be3e46c9ec0d0a53837f"

  url "https://github.com/bosun-hq/bosun/releases/download/v0.1.19/bosun-client-0.1.19-macos-arm64.zip"
  name "Bosun"
  desc "End-to-end encrypted native agent chat"
  homepage "https://github.com/bosun-hq/bosun"

  depends_on arch: :arm64
  app "Bosun.app"
end
