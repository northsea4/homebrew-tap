class CdgoAT0_8_8 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.8"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.8/cdgo_v0.8.8_darwin_arm64.tar.gz"
      sha256 "e5dd802d10560bb9c265fb61e63662d5e1c7c3e7b45ec4915b3145b6f99e6e91"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.8/cdgo_v0.8.8_darwin_amd64.tar.gz"
      sha256 "c69411c686b3e07cf887ebf020987ff55331401a0ccfc940e64ebf078fa7b709"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.8/cdgo_v0.8.8_linux_arm64.tar.gz"
      sha256 "fee61f057e022099f8a53c61f49c4b66161589829071f51d9b10a71e2563117b"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.8/cdgo_v0.8.8_linux_amd64.tar.gz"
      sha256 "1a55c5ef949a762821c6fb0aab16f07fa0ea5623efb11e688ece23baa4d57e05"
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
