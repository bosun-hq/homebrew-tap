class Bosun < Formula
  desc "Bosun machine daemon and CLI"
  homepage "https://github.com/bosun-hq/bosun"
  version "0.1.18"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/bosun-hq/bosun/releases/download/v0.1.18/bosun-0.1.18-darwin-arm64.tar.gz"
    sha256 "83e9f829bb1a31ad09d4990015e736ec2abe42b0b1b4833a8242970d49037a9e"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/bosun-hq/bosun/releases/download/v0.1.18/bosun-0.1.18-linux-x64.tar.gz"
    sha256 "baefa89892c176d8d433b40b1e7af3c9439a50cb38cec9c3aaaf10de85f4f525"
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
