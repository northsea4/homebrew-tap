class CdgoAT0_8_0 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.0/cdgo_v0.8.0_darwin_arm64.tar.gz"
      sha256 "da7abac05d978577fa54308cdee0ebbf8c129c843fb768a903b6b486e04c6d5b"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.0/cdgo_v0.8.0_darwin_amd64.tar.gz"
      sha256 "2a4756b75cb75a5ddd509d8194dabd3f5a7e32dd7ca31dcc6f87fa2e0800ab2f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.0/cdgo_v0.8.0_linux_arm64.tar.gz"
      sha256 "e504994074e32f30c6c47780099877aef27fc774e84e8195c0c284424be9cf46"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.0/cdgo_v0.8.0_linux_amd64.tar.gz"
      sha256 "5578473c42141241ea6c7acc9ed090cb5ac74300df6ea6e23d1b5b32392b1311"
    end
  end

  def install
    bin.install "cdgo"
  end

  def caveats
    <<~EOS
      cdgo 已安装完成。

      可执行文件:
        #{opt_bin}/cdgo

      查看帮助:
        cdgo --help
        cdgo [command] --help

      默认配置位置:
        ~/.cdgo/config.toml
    EOS
  end

  test do
    output = shell_output("#{bin}/cdgo version")
    assert_match "cdgo", output
  end
end
