class ClouddriveGoAT0_6_12 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.12"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.12/clouddrive-go_v0.6.12_darwin_arm64.tar.gz"
      sha256 "754962a8036182482e535ff147e7d4f3363ba3a30408d1b54b455acefd9bed4e"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.12/clouddrive-go_v0.6.12_darwin_amd64.tar.gz"
      sha256 "5d65e31d56a258c1b1d29bd89dbf4ee4b39e9a7818ecdd4137515510fe0295eb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.12/clouddrive-go_v0.6.12_linux_arm64.tar.gz"
      sha256 "49a338dbf01dbec0aa53f1b9e263a4cb0619aecc47ef330d07c58e27e47aaf1f"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.12/clouddrive-go_v0.6.12_linux_amd64.tar.gz"
      sha256 "f27b0e3396186e1cc217a4e1ed87c4682427ec427c9c932765ecaed87180fde1"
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
