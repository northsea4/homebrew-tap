class ClouddriveGoAT0_6_17 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.17"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.17/clouddrive-go_v0.6.17_darwin_arm64.tar.gz"
      sha256 "ee97ba271bd828ed4595e41156c3baedaf107d0a85f49764a3328f6f775416ec"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.17/clouddrive-go_v0.6.17_darwin_amd64.tar.gz"
      sha256 "e727ef672bd59d476f3779593f6bda77cdcd57773f89cc2e520d3a81a2ccf026"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.17/clouddrive-go_v0.6.17_linux_arm64.tar.gz"
      sha256 "f9dc389680bf422645324c9679293c17c37d4cce09099e947ced0f131d270738"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.17/clouddrive-go_v0.6.17_linux_amd64.tar.gz"
      sha256 "c0f0110910c9d53abc41d641a511f13337a1ecabf85046ff6cfe4ab8027ef0d7"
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
