class CdgoAT0_8_54 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.54"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.54/cdgo_v0.8.54_darwin_arm64.tar.gz"
      sha256 "eb438aa8e45a50965d60af53df65f14f6a52699a362cfebd20cd01d1e88a8fad"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.54/cdgo_v0.8.54_darwin_amd64.tar.gz"
      sha256 "f2c773b69bb624101647fa62aca5129a9d8cb58ae7752690768ab8ce07cab96c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.54/cdgo_v0.8.54_linux_arm64.tar.gz"
      sha256 "53cfbbfe7059452c37c3301ab4dbbbd081ff77c5d5449da5c7e2c2fff5dd1389"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.54/cdgo_v0.8.54_linux_amd64.tar.gz"
      sha256 "7952f2451c66daa9d0ce3ba271d8cdf9b1926e7a39e22f5c24730d6f8a128ea0"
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
