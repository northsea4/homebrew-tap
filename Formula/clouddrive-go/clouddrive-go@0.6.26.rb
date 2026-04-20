class ClouddriveGoAT0_6_26 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.26"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.26/clouddrive-go_v0.6.26_darwin_arm64.tar.gz"
      sha256 "372fd3d7e7c759987d5197e5e565a28155dd48d0170372f1caa804022342f3bb"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.26/clouddrive-go_v0.6.26_darwin_amd64.tar.gz"
      sha256 "7b2f5121aa7a1486ebda0b8ac9009c6c4280c52aff7276304dddb15c44768233"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.26/clouddrive-go_v0.6.26_linux_arm64.tar.gz"
      sha256 "ca673cc92077af9717ff9fc951d95dd9b713de9092041e2c0d994f4632556b09"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.26/clouddrive-go_v0.6.26_linux_amd64.tar.gz"
      sha256 "8957ba096ab4d5ec7c3905dd0ac38d3c23864584d34bd7aa86ad87938ffe5cea"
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
