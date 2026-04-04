class ClouddriveGoAT0_6_15 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.15"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.15/clouddrive-go_v0.6.15_darwin_arm64.tar.gz"
      sha256 "0f60271e9198d591dae49f55e70b79327b0e2032b551e078eeac26fb2daf171c"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.15/clouddrive-go_v0.6.15_darwin_amd64.tar.gz"
      sha256 "f3289254fe608d66fbdfdcd25a439f862d1fe7e862db4ff3fc6c11b2e612b4ca"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.15/clouddrive-go_v0.6.15_linux_arm64.tar.gz"
      sha256 "b481cd0cdbecd1701d93773e2a5c79cd5e7be6fe8459b2886bfcd018b72fe94d"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.15/clouddrive-go_v0.6.15_linux_amd64.tar.gz"
      sha256 "618e17125f835352e755d52c06ece5c3d72b41fe65b0c6017ab213257e94ee7f"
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
