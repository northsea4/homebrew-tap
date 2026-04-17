class ClouddriveGoAT0_6_18 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.18"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.18/clouddrive-go_v0.6.18_darwin_arm64.tar.gz"
      sha256 "a13edec6ad9f811aec49d0e2c89e62a9b317f5fc90bbde85b44211b92daf5553"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.18/clouddrive-go_v0.6.18_darwin_amd64.tar.gz"
      sha256 "95f20f5a33fbd6fb802d7747f39f809a3cf4ac49dc116b915c4270f6fe249d86"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.18/clouddrive-go_v0.6.18_linux_arm64.tar.gz"
      sha256 "27d231629d73a83d302aeb2c9761be8c23645f20d0f76404da5d0051fb103e66"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.18/clouddrive-go_v0.6.18_linux_amd64.tar.gz"
      sha256 "4c5e55b6a472c7507971278a7c625c61b37e790b428da38c72ec8320eb16dec1"
    end
  end

  def install
    bin.install "clouddrive-go"
  end

  def caveats
    <<~EOS
      clouddrive-go 已安装完成。

      可执行文件:
        #{opt_bin}/clouddrive-go

      查看帮助:
        clouddrive-go --help
        clouddrive-go [command] --help

      默认配置位置:
        ~/.clouddrive-go/config.toml
    EOS
  end

  test do
    output = shell_output("#{bin}/clouddrive-go version")
    assert_match "clouddrive-go", output
  end
end
