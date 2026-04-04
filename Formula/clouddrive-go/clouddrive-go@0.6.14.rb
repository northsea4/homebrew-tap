class ClouddriveGoAT0_6_14 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.14"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.14/clouddrive-go_v0.6.14_darwin_arm64.tar.gz"
      sha256 "ebaabd582e5657be4792943a7cec37b47c11ae01e02e1e9f7deda518e78a7a8c"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.14/clouddrive-go_v0.6.14_darwin_amd64.tar.gz"
      sha256 "a3bf56979f484d366a740dedb8d4775ef62d75b4a49a9d1fc35629cdf227cd21"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.14/clouddrive-go_v0.6.14_linux_arm64.tar.gz"
      sha256 "60750a5182f5745ddb6b1446fb6a136308690b821ac8e1a7b10b396a9bef91dd"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.14/clouddrive-go_v0.6.14_linux_amd64.tar.gz"
      sha256 "62c9c6b5ef94694c5354a5c13a6b0f3fde582e91f86711b33a0bdcd2027d840f"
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
