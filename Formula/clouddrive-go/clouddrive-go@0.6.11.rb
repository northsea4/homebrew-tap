class ClouddriveGoAT0_6_11 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.11"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.11/clouddrive-go_v0.6.11_darwin_arm64.tar.gz"
      sha256 "3e25d34d3e3a08df5d22c39af0517194d7034e2124f95c9b9951a6a8c673706e"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.11/clouddrive-go_v0.6.11_darwin_amd64.tar.gz"
      sha256 "29d1de203a30084f7bc1af9d95749d51b910f25229a50f3c9e1be45ad7c1c247"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.11/clouddrive-go_v0.6.11_linux_arm64.tar.gz"
      sha256 "564010dceb9bbc28d1367d7f0618077682a2deb0bbdcfe6fbfd485915653983c"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.11/clouddrive-go_v0.6.11_linux_amd64.tar.gz"
      sha256 "125eaf6832f9005a3f75b1493ae601307ad945ac8ee54d78adbf60dd7166e6e1"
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
