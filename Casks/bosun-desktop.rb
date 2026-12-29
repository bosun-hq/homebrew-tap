cask "bosun-desktop" do
  version "0.1.11"
  sha256 "af3d91a5a0ed9bd3cddcdd639789d203a1da20d51868bb585864c88acb8048c2"

  url "https://github.com/bosun-hq/bosun/releases/download/v0.1.11/bosun-client-0.1.11-macos-arm64.zip"
  name "Bosun"
  desc "End-to-end encrypted native agent chat"
  homepage "https://github.com/bosun-hq/bosun"

  depends_on arch: :arm64
  app "Bosun.app"
end
