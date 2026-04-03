class ClouddriveGoAT0_6_8 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.8"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.8/clouddrive-go_v0.6.8_darwin_arm64.tar.gz"
      sha256 "13ec7e4e780c1f3d0eb715d7c31287054649c6877883ff696617d47e79e4a67a"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.8/clouddrive-go_v0.6.8_darwin_amd64.tar.gz"
      sha256 "5c7bfb53004de9817de1cdc64590f500bdad1f8c42e6f78c84edffd6e1d533a8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.8/clouddrive-go_v0.6.8_linux_arm64.tar.gz"
      sha256 "d4937d169a361b32f6a0a049811e3bde54d9d143107ebd97d9caeb3060302d7f"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.8/clouddrive-go_v0.6.8_linux_amd64.tar.gz"
      sha256 "9135f4bd48b09198a3b0aef5e22a92e5705de824db93543a6566f633f8e98332"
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
