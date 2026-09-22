class CdgoAT0_8_6 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.6"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.6/cdgo_v0.8.6_darwin_arm64.tar.gz"
      sha256 "70c2c149430e352a079be426b3ee86c4f523e86c557051242a4908e03caa43b3"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.6/cdgo_v0.8.6_darwin_amd64.tar.gz"
      sha256 "e8c2a520aa60a1ceafa528282af411584706da3c16e19af9eb9f626a49596c17"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.6/cdgo_v0.8.6_linux_arm64.tar.gz"
      sha256 "6aa013d0dc46655bcac2d41fa80fac9de63783eceb9fb288b0c5fd5eb7052fcf"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.6/cdgo_v0.8.6_linux_amd64.tar.gz"
      sha256 "528e18001fd7c8957642c5d5a8e526a1067f0bc5e7f8488dc1c3390acf30d711"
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
