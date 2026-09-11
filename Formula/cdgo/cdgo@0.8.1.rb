class CdgoAT0_8_1 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.1"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.1/cdgo_v0.8.1_darwin_arm64.tar.gz"
      sha256 "3b2a984fe1ab4198ea34ace78e886ee8029e1dcdb4bb8098cb62e3f2c9b71155"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.1/cdgo_v0.8.1_darwin_amd64.tar.gz"
      sha256 "e336a434c6adf1cfc4c23bb89bce76c6fecf9657e6af30e2aa183c39b3a3484a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.1/cdgo_v0.8.1_linux_arm64.tar.gz"
      sha256 "991139d0e2bae7bf756dbb6fae5e47fb1b63f951416ce07ea3d196de92e879a1"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.1/cdgo_v0.8.1_linux_amd64.tar.gz"
      sha256 "880a7ee4d42556533961f6afbc756fb8e2b6cbe84006970c2b54cd9c20d6453e"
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
