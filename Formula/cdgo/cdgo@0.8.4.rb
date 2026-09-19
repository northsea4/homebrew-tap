class CdgoAT0_8_4 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.4"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.4/cdgo_v0.8.4_darwin_arm64.tar.gz"
      sha256 "8ce6716eb54d3ab1dc14eb7e32429d82f9d0b05617f4408dc448d0d6a86df896"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.4/cdgo_v0.8.4_darwin_amd64.tar.gz"
      sha256 "b9588060a8b9d7ca402de42b0d49455a00531291fcc3779f68393b2422c23c5b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.4/cdgo_v0.8.4_linux_arm64.tar.gz"
      sha256 "983bcf0675b6ce8738c89b8d79a90fd195925b2a3585250f7e1334f3f730cc58"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.4/cdgo_v0.8.4_linux_amd64.tar.gz"
      sha256 "757e11629ceadb5b20c5591312f90e7e6d0b57fa700947fe7bbf8147bf324ce9"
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
