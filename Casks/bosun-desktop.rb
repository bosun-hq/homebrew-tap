cask "bosun-desktop" do
  version "0.1.22"
  sha256 "0b32449de79e5ecbf0dbed68b05e179509b40130c022941db2a54821d94a9589"

  url "https://github.com/bosun-hq/bosun/releases/download/v0.1.22/bosun-client-0.1.22-macos-arm64.zip"
  name "Bosun"
  desc "End-to-end encrypted native agent chat"
  homepage "https://github.com/bosun-hq/bosun"

  depends_on arch: :arm64
  app "Bosun.app"
end
