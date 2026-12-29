class Bosun < Formula
  desc "Bosun machine daemon and CLI"
  homepage "https://github.com/bosun-hq/bosun"
  version "0.1.13"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/bosun-hq/bosun/releases/download/v0.1.13/bosun-0.1.13-darwin-arm64.tar.gz"
    sha256 "faf65f603fc4335243d94ec50775a53cd630fb4a48ee0681537e4e51c5ea4911"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/bosun-hq/bosun/releases/download/v0.1.13/bosun-0.1.13-linux-x64.tar.gz"
    sha256 "a7471570a56ddd1667481fcb9c763d92df78202341c070e0f5bd0b2ca9d5d3ad"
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
