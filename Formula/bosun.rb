class Bosun < Formula
  desc "Bosun machine daemon and CLI"
  homepage "https://github.com/bosun-hq/bosun"
  version "0.1.11"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/bosun-hq/bosun/releases/download/v0.1.11/bosun-0.1.11-darwin-arm64.tar.gz"
    sha256 "31ab004c861121f58579c1e1d803f74b5fc29b4eeb0d682154e430772235bb4c"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/bosun-hq/bosun/releases/download/v0.1.11/bosun-0.1.11-linux-x64.tar.gz"
    sha256 "5d0f2957e8006147380fd0c5c649168574d5134103ae03af3080cb0fa2048cf0"
  end

  def install
    bin.install "bosun"
  end

  def caveats
    <<~EOS
      To register or refresh the per-user service from your GUI or systemd user session:
        "#{opt_bin}/bosun" service install --bin "#{opt_bin}/bosun"
      Before removing Bosun, run:
        "#{opt_bin}/bosun" service uninstall
    EOS
  end

  test do
    assert_equal "bosun #{version}", Utils.safe_popen_read(bin/"bosun", "version").strip
  end
end
