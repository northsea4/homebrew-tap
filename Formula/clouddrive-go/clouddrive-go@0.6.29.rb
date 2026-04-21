class ClouddriveGoAT0_6_29 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.29"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.29/clouddrive-go_v0.6.29_darwin_arm64.tar.gz"
      sha256 "ff6341ac6bad89b4c2cb3f5086dd2e7530c7f72db53e01f0759bafba9bf1e7ca"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.29/clouddrive-go_v0.6.29_darwin_amd64.tar.gz"
      sha256 "78c94c7432e14d42c7f2fc646b6690245c451a560abf376c8c391f8e54c15897"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.29/clouddrive-go_v0.6.29_linux_arm64.tar.gz"
      sha256 "08d5d4503e550e77dd7324331c7a6e014895b3d5c9e0b91288edfb588d486720"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.29/clouddrive-go_v0.6.29_linux_amd64.tar.gz"
      sha256 "9c84315e805db8804affbe0e33ed03ea2f6e0b8b57547fa79216b30a37b7995d"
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
