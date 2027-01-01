class Bosun < Formula
  desc "Bosun machine daemon and CLI"
  homepage "https://github.com/bosun-hq/bosun"
  version "0.1.20"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/bosun-hq/bosun/releases/download/v0.1.20/bosun-0.1.20-darwin-arm64.tar.gz"
    sha256 "20b5fac2574d2cb75a85063b53c4b4319f65205e436220427b63e4dad04d3497"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/bosun-hq/bosun/releases/download/v0.1.20/bosun-0.1.20-linux-x64.tar.gz"
    sha256 "b4764bb65ce0222ae4594f0bfabddff3d9e07641d1b56813e727661db298b6c6"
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
