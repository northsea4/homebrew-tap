class ClouddriveGoAT0_6_19 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/clouddrive-go"
  version "0.6.19"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.19/clouddrive-go_v0.6.19_darwin_arm64.tar.gz"
      sha256 "9ab2b9b996ddf6014e31dc98c9787324cb492000a6eb38c2f340861812668ddc"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.19/clouddrive-go_v0.6.19_darwin_amd64.tar.gz"
      sha256 "8fbda504ca68f48f5e8f3e55e34da5552e1a01a90ca93dccf6d2f83b76f767e1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.19/clouddrive-go_v0.6.19_linux_arm64.tar.gz"
      sha256 "f68767678f6e3e0374ced78f66e05636b7ea92a013206e84f8c090d5abe884dd"
    else
      url "https://github.com/northsea4/clouddrive-go/releases/download/v0.6.19/clouddrive-go_v0.6.19_linux_amd64.tar.gz"
      sha256 "056c1bd0ef7ce1c6debfc9e87a20d339eeab13a690a0f3c170f22a2fe51c46ce"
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
