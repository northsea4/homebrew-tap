class CdgoAT0_8_9 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.9"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.9/cdgo_v0.8.9_darwin_arm64.tar.gz"
      sha256 "c00e46ee198007ab1ca054021aaef5ea03a7f2e92ee0697164012552007cce5b"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.9/cdgo_v0.8.9_darwin_amd64.tar.gz"
      sha256 "a33daf8cd3f19e17585a4fed2ff6c83ed6cfacbfc856b6c045462e5fc9cdaa08"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.9/cdgo_v0.8.9_linux_arm64.tar.gz"
      sha256 "dd7cc387e43900ab9bf17ce9d1a100b67114582eaaeb1b695c6df06a47c0d698"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.9/cdgo_v0.8.9_linux_amd64.tar.gz"
      sha256 "cd141bff5a3ee265e305b0acacf58555c7206c296f5064077bec99a589be2d75"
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
