class CdgoAT0_8_10 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.10"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.10/cdgo_v0.8.10_darwin_arm64.tar.gz"
      sha256 "ed532bbdb9990891a5f8d9df7c0cbde898546a6d94c37fb0ef815f22705d1430"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.10/cdgo_v0.8.10_darwin_amd64.tar.gz"
      sha256 "d52ff937a57b45d5f509a18f87452443b40aca04806a41fc502e4b220686e900"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.10/cdgo_v0.8.10_linux_arm64.tar.gz"
      sha256 "4bd9c174056160b8ba14baf19f3bf76b1806692882c9789aed1cc64980c2bb25"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.10/cdgo_v0.8.10_linux_amd64.tar.gz"
      sha256 "07637b4bfe1ce1e3f3bb1ffcbd821825656b344af3a4797bda9412d94596317d"
    end
  end

  def install
    bin.install "cdgo"
  end

  def caveats
    <<~EOS
      cdgo 已安装完成。

      可执行文件:
        #{opt_bin}/cdgo

      查看帮助:
        cdgo --help
        cdgo [command] --help

      默认配置位置:
        ~/.cdgo/config.toml
    EOS
  end

  test do
    output = shell_output("#{bin}/cdgo version")
    assert_match "cdgo", output
  end
end
