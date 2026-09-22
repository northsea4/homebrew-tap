class CdgoAT0_8_7 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.7"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.7/cdgo_v0.8.7_darwin_arm64.tar.gz"
      sha256 "fcd30f08d1895dd7e3a31a58936a0a6559f46d6a3130107e6dad0ae48e1c6de3"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.7/cdgo_v0.8.7_darwin_amd64.tar.gz"
      sha256 "dcf6c4c6ea736a2d8f6e4a3414214e9eb8bf8fe21dea10c3082593aec2d56e8f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.7/cdgo_v0.8.7_linux_arm64.tar.gz"
      sha256 "2e244b74da378256b04559931887610e1f0a9e909a06a5fccce10170d21e69d3"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.7/cdgo_v0.8.7_linux_amd64.tar.gz"
      sha256 "e604ef7dbbbd2d8ed8f4499218384ca010b382a19728f58ad28d971a7224fa9c"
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
