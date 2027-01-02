class Bosun < Formula
  desc "Bosun machine daemon and CLI"
  homepage "https://github.com/bosun-hq/bosun"
  version "0.1.22"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/bosun-hq/bosun/releases/download/v0.1.22/bosun-0.1.22-darwin-arm64.tar.gz"
    sha256 "ac3ce9fe039442a0d37d2b6c8e697cf73b02a9a1f01d2574108f4be3144ae6ab"
  end

  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/bosun-hq/bosun/releases/download/v0.1.22/bosun-0.1.22-linux-x64.tar.gz"
    sha256 "9bd49d9c7325fe2cfe400e8f4ed967afb6766ae45809ba0fc96eab10f267871e"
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
