class CdgoAT0_8_59 < Formula
  desc "Command-line interface for CloudDrive"
  homepage "https://github.com/northsea4/cdgo"
  version "0.8.59"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.59/cdgo_v0.8.59_darwin_arm64.tar.gz"
      sha256 "a3efe690789a0a991bcac1b5025203ba09299e80b0d3bba1fef2be5bf3ca85d3"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.59/cdgo_v0.8.59_darwin_amd64.tar.gz"
      sha256 "373f4a8900cc462c3df51a012aab4b85b7d60560184749f6bb589093458b4d16"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.59/cdgo_v0.8.59_linux_arm64.tar.gz"
      sha256 "d928be6372dad42941dc5949385626dc9031fd16e80c94dcf28402a74398cccc"
    else
      url "https://github.com/northsea4/cdgo/releases/download/v0.8.59/cdgo_v0.8.59_linux_amd64.tar.gz"
      sha256 "ac9921fe7e195ce3e186cdfb36e6f05bd96df8ec5929c292ad9daff2242447d5"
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
