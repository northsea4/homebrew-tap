class CdgoAT0_8_55 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.55"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.55/cdgo_v0.8.55_darwin_arm64.tar.gz"
      sha256 "6d23667e7e5ccaa2572016773736263701047ee8e3ef4ad583d26b3677d2f18c"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.55/cdgo_v0.8.55_darwin_amd64.tar.gz"
      sha256 "81e00f1b0014b92f8dd8bd50d1e9b9911aabea409ff465e251cc18059ddfe6a7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.55/cdgo_v0.8.55_linux_arm64.tar.gz"
      sha256 "5e0b9c9a43edb50a9faf9b3ff3d58ef4a15c760d49e63111b0bea95b7f675eae"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.55/cdgo_v0.8.55_linux_amd64.tar.gz"
      sha256 "e0a6265d1d72f977add810f9d74c96ef97c9ed4fd5cd44ef72fcd08b94e8d1a7"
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
